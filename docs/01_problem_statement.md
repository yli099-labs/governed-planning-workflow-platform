# Problem Statement

The original planning workflow was fragile because the input surface, technical schema, business labels, transformation logic, version meaning, and reporting model were too tightly coupled.

The process was important, recurring, and cross-functional, but it did not have a stable system boundary. Business users needed a familiar way to submit planning input, while the reporting process needed stable fields, repeatable loading, consistent version definitions, and controlled output.

## Legacy Symptoms

- Business-facing labels doubled as technical field names.
- Each planning cycle could trigger template, formula, mapping, or query maintenance.
- Consolidation required repeated manual checking and reshaping.
- Reporting turnaround depended on individual memory and manual coordination.
- Version meaning was not always cleanly separated between working input, approved baseline, reserved scenarios, and review calculations.
- Output was not exposed through a stable reporting-ready contract.

## Root Cause

The workflow treated a user-facing artifact as the system design.

That meant one surface had to act as:

- business input experience;
- schema definition;
- calculation area;
- transformation source;
- version store;
- reporting preparation layer.

The redesign treated planning as a data product with explicit boundaries between the user interface, system schema, mapping rules, transformation logic, and reporting output.

## Design Requirement

The redesigned workflow had to be:

- business-friendly enough for adoption;
- technically stable enough to survive label and cycle changes;
- auditable enough for review;
- maintainable without heroic manual effort;
- reusable across versions and planning periods;
- consumable by reporting without repeated manual reshaping.

The practical challenge was not to replace every tool. It was to separate the responsibilities that had been collapsed into one fragile operating process.
