
# Lab-07: Introduction to UML and Use Case Diagrams

## Student Information

- Name: Thy Rathanak
- Subject: Software Engineering
- Lab: Lab-07
- Topic: Introduction to UML and Use Case Diagrams

## Tools Used

- Java JDK 25
- PlantUML
- Visual Studio Code
- Git and GitHub

## Project Description

This lab models the ITC Campus Library System using UML 2.5.1.

The project includes:
- Actors and system boundaries
- Use Case Diagrams
- Include, Extend, and Generalization relationships
- Fully Dressed Use Case Specifications
- Gherkin Scenarios
- Traceability Matrix
- Diagram Review
- Inter-Library Loan Subsystem
- Package Diagram
- Scope Document
- Test Plan

## Project Structure

```text
lab-07/
├── README.md
├── tools/
│   └── plantuml.jar
├── diagrams/
│   ├── hello.puml
│   └── hello.png
└── specs/
```

## How to Render UML Diagrams

Generate PNG:

```powershell
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/hello.puml
```

Generate SVG:

```powershell
java -jar tools/plantuml.jar -Playout=smetana -tsvg diagrams/hello.puml
```

## Case Study

ITC Campus Library System.

The system supports students, staff, librarians, borrowing, returning, reservations, fines, payments, catalogue management, and notifications.
