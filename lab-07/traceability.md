# Traceability Matrix

## 1. Requirement Coverage

| Req | UC01 | UC02 | UC03 | UC04 | UC05 | UC06 | UC07 | UC08 | UC09 | UC10 | UC11 | UC12 | Test class (JUnit 6) |
|-----|------|------|------|------|------|------|------|------|------|------|------|------|----------------------|
| R1  | x    |      |      |      |      |      |      |      |      |      | x    |      | BorrowBookTest |
| R2  |      | x    |      |      |      |      |      |      |      |      |      |      | ReturnBookTest |
| R3  | x(4a)|      | x    |      |      |      |      |      |      |      |      |      | BorrowBookTest, ReserveBookTest |
| R4  | x(3a)| x(4a)|      | x    |      |      |      |      | x    |      |      |      | BorrowBookTest, ReturnBookTest, PayFineTest, WaiveFineTest |
| R5  |      |      |      | x    |      |      |      |      |      |      |      |      | PayFineTest |
| R6  |      |      |      |      |      |      |      |      |      |      |      |      | ViewAccountTest |
| R7  |      |      |      |      |      |      |      |      |      |      |      |      | ManageCatalogueTest |
| R8  |      |      |      |      |      |      |      |      |      |      |      |      | ExtendLoanTest |
| R9  |      |      |      |      |      |      |      |      |      |      |      |      | SearchCatalogueTest |
| R10 | x    | x    | x    | x    |      | x    |      | x    |      | x    | x    | x    | AuthenticateTest |

**Note:** R1-R5 and R10 are based on the available starter matrix, use-case specifications, and README. R1 and R4 mappings involving UC09 remain provisional. R6-R9 require confirmation against the original requirement definitions. Empty coverage cells must be reviewed during the findings analysis.

## 2. Planned Test Classes

| Use Case | Test Class (JUnit 6) |
|----------|----------------------|
| UC-01 Borrow book | BorrowBookTest |
| UC-02 Return book | ReturnBookTest |
| UC-03 Reserve book | ReserveBookTest |
| UC-04 Pay fine | PayFineTest |
| UC-05 Search catalogue | SearchCatalogueTest |
| UC-06 View my account | ViewAccountTest |
| UC-07 Manage catalogue | ManageCatalogueTest |
| UC-08 Extend loan | ExtendLoanTest |
| UC-09 Waive fine | WaiveFineTest |
| UC-10 Track loan due dates | TrackLoanDueDatesTest |
| UC-11 Authenticate | AuthenticateTest |
| UC-12 Request purchase | RequestPurchaseTest |

## 3. Scenario Methods

### BorrowBookTest
- mainSuccessScenario
- ext2aCardRejected
- ext3aFineAboveLimit
- ext4aCopyReserved

### ReturnBookTest
- mainSuccessScenario
- ext2aCardRejected
- ext4aLateReturnFine
- ext5aCopyDamaged
- ext3aNoActiveLoan

### PayFineTest
- mainSuccessScenario
- ext2aCardRejected
- ext5aPaymentDeclined
- ext5bCampusPayUnreachable
- ext3aNoOutstandingFine

## 4. Findings and Resolution

### 4.1 Forward Traceability (Requirement -> Use Case)

| Requirement | Finding | Resolution |
|---|---|---|
| R1 | Original requirement description is unavailable, so its mapping to UC01 cannot be fully verified. | OQ-1: Ask the Product Owner to provide the original R1 definition. |
| R6 | No confirmed use-case coverage can be established from the original requirement text. | OQ-2: Confirm the R6 definition and whether UC06 View my account covers it. |
| R7 | No confirmed requirement definition is available for UC07 Manage catalogue. | OQ-3: Confirm the R7 definition and its expected catalogue-management functions. |
| R8 | No confirmed requirement definition is available for UC08 Extend loan. | OQ-4: Confirm the R8 definition and whether loan extensions are required. |
| R9 | README references R9 for anonymous catalogue searching, but the original requirement definition is unavailable. | OQ-5: Confirm whether R9 requires anonymous catalogue searching or another function. |

### 4.2 Backward Traceability (Use Case -> Requirement)

| Use Case | Finding | Resolution |
|---|---|---|
| UC01 Borrow book | Covers R3 and R4 through its extensions; R1 mapping remains provisional. | OQ-1: Confirm R1. |
| UC05 Search catalogue | Anonymous searching is mentioned in the README under R9, but the original requirement needs confirmation. | OQ-5: Confirm R9. |
| UC06 View my account | Its provisional R6 mapping needs confirmation. | OQ-2: Confirm R6. |
| UC07 Manage catalogue | Its provisional R7 mapping needs confirmation. | OQ-3: Confirm R7. |
| UC08 Extend loan | Its provisional R8 mapping needs confirmation. | OQ-4: Confirm R8. |
| UC09 Waive fine | Its relationship with R4/R9 is unclear because the README contains conflicting R9 references. | OQ-6: Confirm whether fine waivers are required and which requirement covers them. |
| UC10 Track loan due dates | The README provisionally associates it with R10, while the specifications define R10 as authentication. | OQ-7: Confirm the reminder and due-date requirement. |
| UC12 Request purchase | No independent requirement is identified for this use case. | OQ-8: Confirm whether staff purchase requests are in scope or remove UC12 if unnecessary. |

UC11 Authenticate is retained because R10 explicitly requires identity authentication through the University IdP.

### 4.3 Use Case -> Test Traceability

| Use Case | Test class | Testing consideration |
|---|---|---|
| UC01 Borrow book | BorrowBookTest | Test success, rejected card, fine limit and reserved copy. |
| UC02 Return book | ReturnBookTest | Test success, rejected card, late return, damaged copy and missing active loan. |
| UC04 Pay fine | PayFineTest | Test success, rejected card, declined payment, unavailable CampusPay and no outstanding fine. |
| UC10 Track loan due dates | TrackLoanDueDatesTest | Use a fixed Clock to test reminders and due dates deterministically. |

All 12 use cases have planned JUnit 6 test classes in the matrix. The three specified use cases have their scenario method names listed above.

## 5. Open Questions for the Product Owner

| ID | Open question |
|---|---|
| OQ-1 | What is the exact definition of R1? |
| OQ-2 | What does R6 require, and does it cover View my account? |
| OQ-3 | What does R7 require for catalogue management? |
| OQ-4 | Does R8 explicitly require loan extensions? |
| OQ-5 | Does R9 require anonymous catalogue searching? |
| OQ-6 | Is Waive fine an approved user goal, and which requirement covers it? |
| OQ-7 | What requirement defines due-date tracking and reminders? |
| OQ-8 | Is Request purchase an approved staff function, or should UC12 be removed? |