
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

## Library v1 Use Cases

The diagram uses `UC_01`–`UC_10` as PlantUML-safe aliases and displays the stable
`UC-01`–`UC-10` IDs in each use-case ellipse.

The R1–R10 requirement text was not present in the repository. The coverage column
below provisionally follows the order of the goals in the original `library-v1.puml`;
confirm or update these mappings against the actual requirements before sign-off.

| ID | Name | Primary actor | Goal | Requirements covered |
|---|---|---|---|---|
| UC-01 | Borrow book | Member | A Member borrows an available book for a loan. | R1 (provisional) |
| UC-02 | Return book | Member | A Member returns a borrowed book to close the loan. | R2 (provisional) |
| UC-03 | Reserve book | Member | A Member reserves a book that is currently unavailable. | R3 (provisional) |
| UC-04 | Pay fine | Member | A Member pays an outstanding library fine. | R4 (provisional) |
| UC-05 | Search catalogue | Member or Visitor | A Member or Visitor searches the catalogue to find library items. | R5 (provisional) |
| UC-06 | View my account | Member | A Member reviews active loans, reservations, and outstanding fines. | R6 (provisional) |
| UC-07 | Manage catalogue | Librarian | A Librarian adds, updates, or removes catalogue records. | R7 (provisional) |
| UC-08 | Extend loan | Member | A Member renews an eligible loan. | R8 (provisional) |
| UC-09 | Waive fine | Librarian | A Librarian waives a fine when policy allows. | R9 (provisional) |
| UC-10 | Track loan due dates | Member | A Member checks upcoming due dates to plan returns. | R10 (provisional) |

## Project Structure

```text
lab-07/
├── README.md
├── tools/
│   └── plantuml.jar
├── diagrams/
│   ├── hello.puml
│   ├── hello.png
│   ├── library-v1.puml
│   └── library-v1.png
└── specs/
```

## How to Render UML Diagrams

Generate PNG:

```powershell
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/hello.puml
```

Render the library use-case diagram:

```powershell
java -jar tools/plantuml.jar -Playout=smetana -tpng diagrams/library-v1.puml
```

Generate SVG:

```powershell
java -jar tools/plantuml.jar -Playout=smetana -tsvg diagrams/hello.puml
```

## Case Study

ITC Campus Library System.

The system supports students, staff, librarians, borrowing, returning, reservations, fines, payments, catalogue management, and notifications.

## Task 3 – Relationship justification (library-v2)

| Relationship | From -> To | Reason | Alternative considered |
|---|---|---|---|
| include | UC-01, UC-02, UC-03, UC-04, UC-06, UC-08, UC-10, UC-12 -> UC-11 Authenticate | R10: every action that needs a member identity authenticates the card via the University IdP; same steps each time | copy the authentication steps into 8 use cases (duplication) |
| extend | UC-04 Pay fine -> UC-02 Return book [fine outstanding] | R4: only a late return creates a fine; Return book works without it | include (wrong: would mean every return pays a fine) |
| generalization | Student --\|> Member | same goals as Member (R1-R5, R9) | two unrelated actors with duplicated lines |
| generalization | Staff --\|> Member | same goals as Member, plus UC-12 Request purchase (staff only) | keep one Member and note the difference in the spec |
| REJECTED include | UC-05 Search catalogue -> UC-11 | R9: anonymous visitors may search without identity | - |
| REJECTED generalization | Pay online / Pay at desk --\|> UC-04 Pay fine | same goal, only the payment step differs: handled as extensions 4a/4b in the UC-04 spec | use case generalization (two almost identical children) |

Counts in library-v2: associations 17 · include 8 · extend 1 · generalization 2
(associations > include + extend ✔)

---

## Task 5 – Traceability and Review

### Deliverables

- [x] Created `traceability.md` with requirement coverage R1-R10 and use cases UC01-UC12.
- [x] Added planned JUnit 6 test classes and scenario methods for UC-01, UC-02 and UC-04.
- [x] Documented forward and backward traceability findings and open questions.
- [x] Created `review.md` identifying 10 distinct mistakes with checklist rules and fixes.
- [x] Created `diagrams/library-final.puml` based on library-v2.
- [x] Added the Time actor and reminder note.
- [x] Ran PlantUML syntax validation using `-checkonly`.
- [x] Generated `diagrams/library-final.png`.

### Six-Point UML Checklist

- [x] **1. System boundary:** Named Campus Library System boundary.
- [x] **2. Use-case goals:** Use cases represent user goals, not individual interface steps.
- [x] **3. Actors:** External roles and supporting systems are represented correctly.
- [x] **4. Relationships:** Include, extend and generalization arrows have correct directions.
- [x] **5. Readability:** Diagram contains 12 use cases and avoids unnecessary decomposition.
- [x] **6. Identification:** Every use case has a stable UC-01 to UC-12 ID.

### Final Diagram

- Source: `diagrams/library-final.puml`
- Rendered image: `diagrams/library-final.png`