# TOGAF Standard, 10th Edition Practice Exam

A self-contained, offline practice exam for the TOGAF Standard, 10th Edition certifications.
Pick **Foundation (OGEA-101)** or **Practitioner (OGEA-102)**, choose how many questions, and
get instant feedback plus a review of every missed question at the end.

## Use it

Open `index.html` in any modern browser. No server, install, or network connection is needed.

The exam is also published with GitLab Pages (behind Midway) on every push to `main`; see
Deploy → Pages in this project for the URL. `.gitlab-ci.yml` copies the committed `index.html`,
so run `./build.sh` and commit before pushing question changes.

| Exam | Questions in pool | Real exam format | Pass mark |
|---|---|---|---|
| Foundation (OGEA-101) | 204 | 40 questions, 60 minutes, closed book | 60% |
| Practitioner (OGEA-102) | 43 | 8 scenario questions, 90 minutes, open book | 60% |

Questions and answer choices are shuffled on every attempt. The real Practitioner exam uses
graduated scoring (5/3/1/0 points per option); this practice test marks only the best answer as correct.

## Files

| File | Purpose |
|---|---|
| `index.html` | The built exam (generated; do not edit by hand) |
| `TOGAF10_Foundation_Question_Pool.json` | Foundation question pool |
| `TOGAF10_Practitioner_Question_Pool.json` | Practitioner question pool |
| `template_head.html`, `template_app.html` | Page markup, styles, and app logic |
| `build.sh` | Embeds both pools into `index.html` |
| `Supplemental_Pool_LICENSE.txt` | MIT license notice for adapted questions |

## Edit questions and rebuild

Each pool is a JSON array in this format:

```json
{
  "id": "F001",
  "section": "0",
  "correct": 0,
  "refs": "",
  "question": "Question text",
  "answers": ["Choice A", "Choice B", "Choice C", "Choice D"],
  "figure": "",
  "correct_letter": "A"
}
```

`correct` is the 0-based index into `answers`, and `correct_letter` must match it (0 = A).

`section` places the question in a study guide module, which you can select on the setup screen:

| Pool | `section` values |
|---|---|
| Foundation | `0`–`5` = Modules 0–5 (TOGAF Standard Parts 0–5) |
| Practitioner | `P1`–`P7` = Modules P1–P7 (Series Guide groups); `ADM` = scenarios based on the core Standard rather than a Series Guide |

Section names are defined in `template_app.html` (`sections`). F001–F076 and P001–P027 use their
study guide module. The adapted questions use the TOGAF Standard Part cited by the source; five Foundation
questions that cite only a Series Guide (F105, F140, F176 → `1`; F152, F153 → `2`) were placed by topic.
After editing either pool, rebuild the page:

```bash
./build.sh
```

## Question sources

- **F001–F076, P001–P027:** the team's TOGAF study buddy quiz bank (original wording, Modules 0–5 and P1–P7).
- **F077–F204, P028–P043:** adapted from [csahli/TOGAF_EA_10_Prep](https://github.com/csahli/TOGAF_EA_10_Prep)
  under the MIT License (see `Supplemental_Pool_LICENSE.txt`). Answers reflect that author's
  interpretation, not an Open Group answer key.

## Disclaimer

This is an independent study aid. The questions are original practice items, not actual exam
questions, and may contain errors. Verify answers against the official TOGAF Standard, which wins
wherever it disagrees with this material. For official practice tests, use The Open Group Shop.

TOGAF® is a registered trademark of The Open Group.
