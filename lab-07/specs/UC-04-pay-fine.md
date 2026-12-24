# USE CASE UC-04: Pay fine

**Scope:** Campus Library System (system use case)

**Level:** User goal

**Primary actor:** Member (Student or Staff)

**Goal:** The Member pays an outstanding library fine.

**Stakeholders and interests:**
- Member: Wants to pay outstanding fines and update their account.
- Library: Wants accurate payment records and outstanding fine balances.
- CampusPay: Wants to process online payments securely.
- Library Director (offstage): Wants fines collected and library financial records maintained correctly.

**Preconditions:**
- The Member has a valid university card.
- The Member has an outstanding library fine.
- CampusPay is available to process online payments.
- The Member is identified through the University IdP.

**Minimal guarantee:**
- No payment is recorded as successful unless CampusPay confirms it.
- The outstanding fine remains unchanged if payment fails.
- The system preserves the payment attempt for appropriate tracking.

**Success guarantee:**
- CampusPay confirms the payment.
- The system records the successful payment.
- The Member's outstanding fine balance is updated.

**Trigger:** The Member requests to pay an outstanding library fine.

## Main Success Scenario

1. Member requests to pay an outstanding fine.
2. System authenticates the Member (UC-11 Authenticate).
3. System retrieves and displays the Member's outstanding fine balance.
4. Member confirms the amount to pay.
5. System sends the payment request to CampusPay.
6. CampusPay processes and confirms the payment.
7. System records the successful payment.
8. System updates the Member's outstanding fine balance.
9. System confirms the payment to the Member.

## Extensions

**2a. University IdP rejects the card**
- 2a1. System informs the Member that authentication failed.
- 2a2. The use case fails. No payment is processed.

**5a. CampusPay declines the payment**
- 5a1. CampusPay rejects the payment request.
- 5a2. System informs the Member that the payment was declined.
- 5a3. System does not record the payment as successful.
- 5a4. The outstanding fine remains unchanged.
- 5a5. The use case fails.

**5b. CampusPay is unreachable**
- 5b1. System cannot connect to CampusPay.
- 5b2. System informs the Member that payment cannot be processed at this time.
- 5b3. System does not record the payment as successful.
- 5b4. The outstanding fine remains unchanged.
- 5b5. The use case fails.

**3a. No outstanding fine**
- 3a1. System detects that the Member has no outstanding fine.
- 3a2. System informs the Member that no payment is required.
- 3a3. The use case ends without processing a payment.

## Special Requirements
- Payment information must be transmitted securely.
- The system must prevent duplicate payment records.
- The system must update the fine balance only after payment confirmation from CampusPay.

## Business Rules
- R4: Late returns incur a fine of 0.50 per day, and Members with outstanding fines above 10.00 cannot borrow.
- R5: Fines are paid online through CampusPay.
- R10: Actions requiring Member identity must authenticate through the University IdP.

## Open Issues
- Confirm whether CampusPay supports refunds or payment cancellation.
- Confirm how the system handles delayed payment confirmations.
- Confirm whether other payment methods will be supported in the future.
