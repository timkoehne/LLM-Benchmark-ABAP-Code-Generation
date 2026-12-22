"""Compare success on tasks with frequent interface mismatches to other tasks.

The prompts do not specify the ABAP interface, so a generated class can be valid
while the unit test cannot call it; the syntax check of the test class then
fails. A task is "affected" if at least THRESHOLD of the submissions that
reached the unit-test stage failed that check. Tasks that never reached the
stage are reported separately.

    python interface_mismatch.py
"""

import pandas as pd

from common import MODEL_ABBREVIATIONS, MODEL_ORDER, SUCCESS, UNIT_TEST_FAILED
from trial_outcomes import build_trials

THRESHOLD = 0.5
THRESHOLDS = [0.3, 0.4, 0.5, 0.6, 0.7]
MISMATCH = "unittest syntax check failed"
CLASS_SYNTAX = "syntax check failed"
UNIT_TEST_STAGE = [MISMATCH, UNIT_TEST_FAILED, SUCCESS]


def mismatch_share_per_task(events):
    """Share of unit-test-stage submissions with a mismatch; NaN if none reached it."""
    reached = events[events["event"].isin(UNIT_TEST_STAGE)]
    share = (reached["event"] == MISMATCH).groupby(reached["Prompt"]).mean()
    return share.reindex(events["Prompt"].unique())


def main():
    df, _ = build_trials()
    df["solved"] = df["success_round"].notna()
    events = df.assign(event=df["events"].str.split("|")).explode("event")
    share = mismatch_share_per_task(events)

    print(f"{len(share)} tasks, {share.isna().sum()} never reached the unit-test stage: "
          f"{sorted(share.index[share.isna()])}\n")

    print("threshold  affected  other  success affected  success other  "
          "lower for all models  repaired")
    for threshold in THRESHOLDS:
        affected = df[df["Prompt"].isin(share.index[share >= threshold])]
        other = df[df["Prompt"].isin(share.index[share < threshold])]
        a = affected.groupby("Model")["solved"].mean()
        o = other.groupby("Model")["solved"].mean()
        solving = df.groupby("Model")["solved"].any()
        lower = (a < o)[solving].all()
        # Successful trials that first failed the test-class check at least once.
        solved = affected[affected["solved"]]
        repaired = solved["events"].str.split("|").apply(lambda e: MISMATCH in e).mean()
        print(f"{threshold:>9.0%}{affected['Prompt'].nunique():>10}"
              f"{other['Prompt'].nunique():>7}{affected['solved'].mean():>18.1%}"
              f"{other['solved'].mean():>15.1%}{str(lower):>22}{repaired:>10.1%}")

    affected = df["Prompt"].isin(share.index[share >= THRESHOLD])
    other = df["Prompt"].isin(share.index[share < THRESHOLD])
    counts = events.groupby(["Model", "event"]).size().unstack(fill_value=0)
    mismatch_share = counts[MISMATCH] / (counts[MISMATCH] + counts[CLASS_SYNTAX])
    print(f"\nper model (threshold {THRESHOLD:.0%}); last column: test-class failures "
          "as share of all failed syntax checks")
    rows = {
        MODEL_ABBREVIATIONS[m]: [
            df[affected & (df["Model"] == m)]["solved"].mean(),
            df[other & (df["Model"] == m)]["solved"].mean(),
            mismatch_share[m],
        ]
        for m in MODEL_ORDER if m in counts.index
    }
    table = pd.DataFrame(rows, index=["affected", "other", "mismatch share"]).T
    print(table.map("{:.1%}".format).to_string())
    total = counts[[MISMATCH, CLASS_SYNTAX]].sum()
    print(f"all models: {total[MISMATCH] / total.sum():.1%}")


if __name__ == "__main__":
    main()
