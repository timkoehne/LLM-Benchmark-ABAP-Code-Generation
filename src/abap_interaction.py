from html import unescape
import json
import os
from typing import List, Literal
from abap_adt_py.adt_client import AdtClient
from abap_adt_py.exceptions import AdtError
from dotenv import load_dotenv
import xml.etree.ElementTree as ET
import re
import tqdm

from config import UNITTEST_DIR, result_file
from feedback import (
    FEEDBACK_ACTIVATION_FAILED,
    FEEDBACK_CLASS_NAME_NOT_FOUND,
    FEEDBACK_CLASS_NOT_CREATED,
    FEEDBACK_NOT_ONE_PUBLIC_METHOD,
    FEEDBACK_SOURCE_NOT_SET,
    FEEDBACK_SUCCESS,
    FEEDBACK_SYNTAX_FAILED,
    FEEDBACK_UNITTEST_FAILED,
    FEEDBACK_UNITTEST_SYNTAX_FAILED,
)


load_dotenv()

# Defaults match the ABAP Cloud Developer Trial 2025 Docker image.
SAP_HOST = os.getenv("SAP_HOST", "http://localhost:50000")
SAP_USER = os.getenv("SAP_USER", "DEVELOPER")
SAP_PASSWORD = os.getenv("SAP_PASSWORD", "ABAPtr2025#SP00")
SAP_CLIENT = os.getenv("SAP_CLIENT", "001")


def get_unittest_src(unittest_file: str):
    with open(unittest_file, "r") as file:
        test_src = file.read()
        return test_src


def unittest_find_method_calls(
    default_class_name: str, unittest_file: str
) -> List[str]:
    test_src = get_unittest_src(unittest_file)
    # Match only up to the parenthesis right after the method name. A greedy
    # ".*\(" ran to the last parenthesis of the line, so calls with nested
    # parentheses in their arguments produced several different matches
    # (or cut off part of the arguments when replaced).
    finds = list(set(re.findall(f"{default_class_name}=>\\w+\\s*\\(", test_src)))
    return finds


def class_find_method_calls(client: AdtClient, class_name: str):
    class_uri = f"/sap/bc/adt/oo/classes/{class_name}"
    resp = client.object_structure(class_uri)
    methods = [
        m
        for m in resp["components"]
        if "type" in m
        and m["type"] == "CLAS/OM"
        and "visibility" in m
        and m["visibility"] == "public"
    ]
    method_names = [m["name"] for m in methods if "name" in m]
    return method_names


def build_unittest_src(client: AdtClient, class_name: str, prompt_file: str, chat):
    default_class_name = f"z_humaneval_{str.zfill(prompt_file[:-4], 3)}"
    unittest_file = os.path.join(UNITTEST_DIR, f"{default_class_name}_test.abap")

    unittest_method_calls = unittest_find_method_calls(
        default_class_name, unittest_file
    )
    class_methods = class_find_method_calls(client, class_name)

    if len(unittest_method_calls) == 1 and len(class_methods) == 1:
        unittest_src = get_unittest_src(unittest_file)
        new_method_call = f"{class_name}=>{class_methods[0]}("
        unittest_src = unittest_src.replace(unittest_method_calls[0], new_method_call)
        # print(f"replaced {unittest_method_calls[0]} with {new_method_call}")
        return unittest_src
    else:
        add_to_chat(chat, FEEDBACK_NOT_ONE_PUBLIC_METHOD)
        return ""


def run_unit_tests(client: AdtClient, class_uri: str, chat):
    result = client.run_unit_test(class_uri)

    if len(result) > 0:
        add_to_chat(
            chat,
            f"{FEEDBACK_UNITTEST_FAILED}\n{result}\n Try to fix the class, not the unit test.",
        )
        success = False
    else:
        add_to_chat(
            chat,
            FEEDBACK_SUCCESS,
        )
        success = True
    return success


def create_test_class_include(client: AdtClient, class_name: str, class_uri: str):
    try:
        lock_handle: str = client.lock(class_uri)
        client.create_test_class_include(class_name, lock_handle)
    finally:
        client.unlock(class_uri, lock_handle)


def only_errors(syntaxcheck_results):
    # The syntax check also returns warnings ("W") and infos ("I"), e.g.
    # "The regex standard POSIX is deprecated". They do not stop activation,
    # so they must not fail the check.
    return [r for r in syntaxcheck_results if r.get("type") not in ("W", "I")]


def syntax_check(client: AdtClient, class_uri: str, src: str, chat) -> bool:
    syntaxcheck_results = only_errors(client.syntax_check(class_uri, class_uri, src))
    if len(syntaxcheck_results) > 0:
        add_to_chat(
            chat,
            f"{FEEDBACK_SYNTAX_FAILED}\n{syntaxcheck_results}",
        )
        success = False
    else:
        success = True
    return success


def syntax_check_unittest(client: AdtClient, class_uri: str, src: str, chat) -> bool:
    syntaxcheck_results = only_errors(client.syntax_check(class_uri, class_uri, src))
    if len(syntaxcheck_results) > 0:
        add_to_chat(
            chat,
            f"{FEEDBACK_UNITTEST_SYNTAX_FAILED}\n{syntaxcheck_results}\nTry to fix the class, not the unit test.",
        )
        success = False
    else:
        success = True
    return success


def create_class(client: AdtClient, class_name: str, chat) -> bool:
    try:
        try:
            _create_class(client, class_name)
        except AdtError as e:
            if "already exist" not in e.sap_message:
                raise
            # left over from an aborted run, delete it and try again
            tqdm.tqdm.write(f"Deleting leftover class {class_name}")
            delete_class(client, f"/sap/bc/adt/oo/classes/{class_name}")
            _create_class(client, class_name)
        success = True
    except Exception as e:
        add_to_chat(
            chat,
            f"{FEEDBACK_CLASS_NOT_CREATED}\n{error_details(e)}",
        )
        success = False
    return success


def _create_class(client: AdtClient, class_name: str):
    client.create(
        object_type="CLAS/OC",
        name=class_name,
        description="Automatically created class for benchmarking purposes",
        parent="$TMP",
    )


def set_source(
    client: AdtClient,
    class_uri: str,
    src: str,
    chat,
    suffix: Literal["/source/main", "/includes/testclasses"] = "/source/main",
):
    try:
        lock_handle: str = client.lock(class_uri)
        try:
            client.set_object_source(f"{class_uri}{suffix}", src, lock_handle)
            success = True
        finally:
            client.unlock(class_uri, lock_handle)
    except Exception as e:
        add_to_chat(
            chat,
            f"{FEEDBACK_SOURCE_NOT_SET}\n{error_details(e)}",
        )
        success = False
    return success


def activate_class(client: AdtClient, class_uri: str, chat) -> bool:
    try:
        client.activate(class_uri, class_uri)
        success = True
    except Exception as e:
        error_text = str(e)
        add_to_chat(
            chat,
            f"{FEEDBACK_ACTIVATION_FAILED}\n{error_text}",
        )
        success = False
    return success


def delete_class(client: AdtClient, class_uri: str):
    lock_handle: str = client.lock(class_uri)
    try:
        client.delete(class_uri, lock_handle)
    finally:
        client.unlock(class_uri, lock_handle)


def clean_longtext(longtext_html: str) -> str:
    clean_text = ""
    if longtext_html:
        decoded_html = unescape(longtext_html)
        try:
            text = re.sub(r"<br\s*/?>", "\n", decoded_html, flags=re.IGNORECASE)
            text = re.sub(r"</p>", "\n\n", text, flags=re.IGNORECASE)
            text = re.sub(r"<p[^>]*>", "", text, flags=re.IGNORECASE)
            text = re.sub(r"<[^>]+>", "", text)
            lines = [line.strip() for line in text.split("\n")]
            cleaned_lines = []
            prev_empty = False
            for line in lines:
                if line:
                    cleaned_lines.append(line)
                    prev_empty = False
                elif not prev_empty:
                    cleaned_lines.append("")
                    prev_empty = True
            clean_text = "\n".join(cleaned_lines).strip()
        except:
            clean_text = decoded_html
    return clean_text


def error_details(e: Exception):
    # abap_adt_py keeps SAP's XML response on the error
    try:
        return parse_error_xml(getattr(e, "response_text", ""))
    except ET.ParseError:
        return str(e)


def parse_error_xml(xml_string):
    root = ET.fromstring(xml_string)

    exception_type = (
        root.find(".//type").get("id") if root.find(".//type") is not None else None,  # type: ignore
    )[0]
    message = (
        root.find(".//message").text if root.find(".//message") is not None else None,  # type: ignore
    )[0]

    properties = {}
    for entry in root.findall(".//entry"):
        key = entry.get("key")
        value = entry.text
        properties[key] = value

    longtext_html = properties.get("LONGTEXT", "")
    clean_text = clean_longtext(longtext_html)

    return {
        "exception_type": exception_type,
        "message": message,
        "longtext": clean_text,
    }


def add_to_chat(chat, content):
    chat.append(
        {
            "role": "user",
            "content": content,
        }
    )


def run_abap_interaction(model_name: str):
    client: AdtClient = AdtClient(
        sap_host=SAP_HOST,
        username=SAP_USER,
        password=SAP_PASSWORD,
        client=SAP_CLIENT,
        language="EN",
    )
    client.login()

    filename = result_file(model_name)
    with open(filename, "r", encoding="utf-8") as file:
        prompt_files = json.load(file)
    for prompt_file, chats in tqdm.tqdm(
        prompt_files.items(), "Processing prompts", leave=False
    ):

        for chat in tqdm.tqdm(chats, desc=f"Processing {prompt_file}", leave=False):

            if chat[-1]["role"] == "user":
                continue
            if chat[-1]["content"] == FEEDBACK_SUCCESS:
                continue

            skip_remaining_steps = False
            class_created = False
            last_message = chat[-1]
            src = last_message["content"]

            match_class_name = re.match(
                r"CLASS\s+(\w+)", src, re.MULTILINE | re.IGNORECASE
            )
            if match_class_name:
                class_name = match_class_name.group(1)
                class_uri = f"/sap/bc/adt/oo/classes/{class_name}"
            else:
                add_to_chat(
                    chat,
                    FEEDBACK_CLASS_NAME_NOT_FOUND,
                )
                skip_remaining_steps = True

            if not skip_remaining_steps:
                class_created = create_class(client, class_name, chat)
                if not class_created:
                    skip_remaining_steps = True

            if not skip_remaining_steps:
                success = syntax_check(client, class_uri, src, chat)
                if not success:
                    skip_remaining_steps = True

            if not skip_remaining_steps:
                success = set_source(client, class_uri, src, chat)
                if not success:
                    skip_remaining_steps = True

            if not skip_remaining_steps:
                success = activate_class(client, class_uri, chat)
                if not success:
                    skip_remaining_steps = True

            if not skip_remaining_steps:
                create_test_class_include(client, class_name, class_uri)
                unittest_src = build_unittest_src(client, class_name, prompt_file, chat)
                if unittest_src == "":
                    skip_remaining_steps = True

                success = syntax_check_unittest(
                    client, class_uri + "/includes/testclasses", unittest_src, chat  # type: ignore
                )
                if not success:
                    skip_remaining_steps = True

                if not skip_remaining_steps:
                    success = set_source(
                        client, class_uri, unittest_src, chat, "/includes/testclasses"
                    )
                    success = True
                    if not success:
                        skip_remaining_steps = True

                if not skip_remaining_steps:
                    success = activate_class(client, class_uri, chat)
                    if not success:
                        skip_remaining_steps = True

                if not skip_remaining_steps:
                    success = run_unit_tests(client, class_uri, chat)

            if class_created:
                try:
                    delete_class(client, class_uri)
                except Exception as e:
                    tqdm.tqdm.write(f"Could not delete class {class_name}: {e}")

        with open(filename, "w", encoding="utf-8") as file:
            file.write(json.dumps(prompt_files, indent=4, ensure_ascii=False))
