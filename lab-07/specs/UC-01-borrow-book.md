# USE CASE UC-01: Borrow book

**Scope:** Campus Library System (system use case)

**Level:** User goal

**Primary actor:** Member (Student or Staff)

**Goal:** The Member borrows an available book from the library.

**Stakeholders and interests:**
- Member: Wants to borrow an available book easily and receive its due date.
- Library: Wants accurate loan records and book availability.
- Library Director (offstage): Wants borrowing rules to be followed and library resources managed properly.

**Preconditions:**
- The Member has a valid university card.
- The selected book copy exists in the library catalogue.
- The book copy is available for borrowing.

**Minimal guarantee:**
- No loan is created if borrowing fails.
- The book copy's availability remains unchanged if the loan is unsuccessful.

**Success guarantee:**
- A loan record is created for the Member.
- The book copy is marked as ON_LOAN.
- The due date is recorded and communicated to the Member.

**Trigger:** The Member presents a book copy and university card at a desk terminal or self-service kiosk.

## Main Success Scenario

1. Member presents the university card and selected book copy.
2. System authenticates the Member (UC-11 Authenticate).
3. System checks whether the Member has an outstanding fine above 10.00.
4. System checks whether the selected book copy is available and not reserved for another Member.
5. System creates a loan record for the Member.
6. System calculates and records the due date.
7. System marks the book copy as ON_LOAN.
8. System confirms the loan and provides the due date to the Member.

## Extensions

**2a. University IdP rejects the card**
- 2a1. System informs the Member that authentication failed.
- 2a2. The use case fails. No loan is created.

**3a. Outstanding fine above 10.00 (R4)**
- 3a1. System detects that the Member's outstanding fine exceeds 10.00.
- 3a2. System refuses the borrowing request and informs the Member.
- 3a3. The use case fails. No loan is created.

**4a. Copy reserved for another Member (R3)**
- 4a1. System detects that the selected copy is reserved for another Member.
- 4a2. System informs the Member that the copy cannot be borrowed.
- 4a3. The use case fails. No loan is created.

## Special Requirements
- The system should respond quickly enough for self-service borrowing.
- The system must securely authenticate Members through the University IdP.
- The system must accurately record loan and due-date information.

## Business Rules
- R3: A reserved book is held for the reserving Member for 3 days when it becomes available.
- R4: Members with outstanding fines above 10.00 cannot borrow.
- R10: Actions requiring Member identity must authenticate through the University IdP.

## Open Issues
- Confirm the maximum borrowing period and number of books allowed per Member.
- Confirm the exact response-time requirement for self-service borrowing.
