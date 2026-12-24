# USE CASE UC-02: Return book

**Scope:** Campus Library System (system use case)

**Level:** User goal

**Primary actor:** Member (Student or Staff)

**Goal:** The Member returns a borrowed book and closes the loan.

**Stakeholders and interests:**
- Member: Wants to return the book and have the loan closed correctly.
- Library: Wants returned copies recorded as available or damaged.
- Librarian: Wants accurate loan and fine records.
- Library Director (offstage): Wants books returned on time and library resources properly managed.

**Preconditions:**
- The Member has a valid university card.
- The book copy has an active loan record.
- The Member is identified through the University IdP.

**Minimal guarantee:**
- The system preserves the existing loan record if the return cannot be completed.
- The system does not incorrectly mark a book as available.

**Success guarantee:**
- The loan is closed.
- The return date is recorded.
- The book copy's status is updated correctly.
- Any applicable late fine is recorded.

**Trigger:** The Member presents the borrowed book copy and university card at a desk terminal or self-service kiosk.

## Main Success Scenario

1. Member presents the university card and borrowed book copy.
2. System authenticates the Member (UC-11 Authenticate).
3. System identifies the active loan associated with the book copy.
4. System records the return date.
5. System closes the loan record.
6. System marks the book copy as AVAILABLE.
7. System confirms that the return is complete.

## Extensions

**2a. University IdP rejects the card**
- 2a1. System informs the Member that authentication failed.
- 2a2. The use case fails. The loan remains active.

**4a. Late return (R4)**
- 4a1. System detects that the return date is later than the due date.
- 4a2. System calculates a fine of 0.50 per overdue day.
- 4a3. System records the fine against the Member's account.
- 4a4. System offers the Member the option to pay the fine immediately through UC-04 Pay fine.
- 4a5. The Member may choose to pay or pay later. The return process rejoins at step 5.

**5a. Copy reported damaged**
- 5a1. System records that the returned copy is damaged.
- 5a2. System closes the loan record.
- 5a3. System marks the copy as DAMAGED instead of AVAILABLE.
- 5a4. The use case ends successfully.

**3a. No active loan found**
- 3a1. System informs the Member that no active loan exists for the presented copy.
- 3a2. The use case fails without changing the loan record.

## Special Requirements
- Loan closure and return status updates must be consistent.
- Fine calculations must be accurate.
- The return process should be available at desk terminals and self-service kiosks.

## Business Rules
- R2: Members can return books at the desk or kiosk, and the loan is closed immediately.
- R4: Late returns incur a fine of 0.50 per day.
- R10: Actions requiring Member identity must authenticate through the University IdP.

## Open Issues
- Confirm how damaged copies are inspected and reported.
- Confirm whether partial overdue days count as a full day.
- Confirm the process for handling books returned without a valid university card.
