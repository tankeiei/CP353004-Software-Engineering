# CP353004 / SC313004 — Software Engineering (Sec 1)

Coursework, worksheets, and lab reports portfolio for **CP353004 / SC313004: Software Engineering**, Section 1, College of Computing, Khon Kaen University (KKU).

- **Course Code:** CP353004 / SC313004 (Sec 1)
- **Course Name:** Software Engineering
- **Student:** แทนคุณ พันธ์กุล (`673380301-0`)
- **Faculty:** College of Computing, Khon Kaen University (KKU)

---

## Labs & Reports

| Lab | Topic | Status | Files & Links |
| :--- | :--- | :--- | :--- |
| **Lab 1** | Project Planning (Gantt Chart & PERT Chart) | Completed | [Worksheet V2 (PDF)](./lab1/Lab1_ProjectPlanning_Worksheet_V2.pdf) · [Worksheet Completed (PDF)](./lab1/Lab1_ProjectPlanning_Worksheet_Completed.pdf) · [Gantt Chart (XLSX)](./lab1/Lab1_GanttChart_2DAnimation.xlsx) · [PERT Chart (PNG)](./lab1/pert_chart_bw.png) |
| **Lab 2** | Software Estimation Techniques | Completed | [Report Completed (PDF)](./lab2/Lab2_SoftwareEstimationTechniques_Completed.pdf) · [Report Completed (DOCX)](./lab2/Lab2_SoftwareEstimationTechniques_Completed.docx) |
| **Lab 3** | Version Control with Git & GitHub | Completed | [Submodule (`lab3/`)](./lab3) · [Standalone Repo](https://github.com/tankeiei/Lab3_Sec1_673380301-0_SoftwareEN) |
| **Lab 5** | Test Automation (Event Registration) | In Progress | [Lab 5 Guide (`README.md`)](./lab5/README.md) · [UAT Report (DOCX)](./lab5/Lab5_TestAutomation_Report.docx) · [Starter Files](./lab5/Starterfiles/Lab5/) |

---

## Repository Structure

```text
.
├── lab1/          # Project Planning — Worksheet, Gantt Chart (.xlsx), PERT Chart (.png)
├── lab2/          # Software Estimation Techniques — Worksheet & Completed Report
├── lab3/          # Git Submodule -> tankeiei/Lab3_Sec1_673380301-0_SoftwareEN
├── lab5/          # Test Automation (Robot Framework / UAT) — Starter files & Report
├── .gitignore
├── .gitmodules
└── README.md
```

---

## Cloning with Submodules

Since `lab3` is linked as a Git submodule, clone this repository with `--recurse-submodules`:

```bash
git clone --recurse-submodules https://github.com/tankeiei/CP353004-Software-Engineering.git
```

If you already cloned without `--recurse-submodules`, initialize the submodule with:

```bash
git submodule update --init --recursive
```
