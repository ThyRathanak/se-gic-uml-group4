# Lab-08: Class Diagrams — ITC Campus Library System

## Task 1: Domain Model from the Use Cases

### Noun Table

| Noun | Decision | Reason |
|---|---|---|
| Book | class | Core catalogue entity searched and reserved by members (UC-02, UC-05, UC-08). |
| Copy | class | Physical item with its own barcode, shelf, and availability state; separate from Book (UC-02, UC-03, UC-04, UC-08). |
| Member | class | Library user who borrows, reserves, and pays fines (UC-01, UC-02, UC-03, UC-05, UC-06, UC-07). |
| Loan | class | Records a borrowing transaction with borrow, due, and return dates (UC-03, UC-04, UC-07). |
| Reservation | class | Tracks a member's queued request for a book with no available copy (UC-04, UC-05). |
| Fine | class | Tracks an overdue penalty issued on return and paid by the member (UC-03, UC-04, UC-06). |
| Librarian | class | Staff actor who registers members, handles loans/returns, and manages the catalogue (UC-01, UC-03, UC-04, UC-08). |
| Money | class | Value object (`<<record>>`) pairing a `BigDecimal` amount with a currency for fines (UC-04, UC-06). |
| Isbn | class | Value object (`<<record>>`) encapsulating validated book ISBN identity (UC-02). |
| Email | class | Value object (`<<record>>`) representing a validated e-mail address (UC-01, UC-07). |
| CopyStatus | class | Enumeration (`<<enumeration>>`) of copy lifecycle states: `AVAILABLE`, `ON_LOAN`, `RESERVED`, `LOST`, `WITHDRAWN` (UC-02, UC-03, UC-08). |
| ReservationStatus | class | Enumeration (`<<enumeration>>`) of reservation lifecycle states: `QUEUED`, `NOTIFIED`, `FULFILLED`, `CANCELLED` (UC-04, UC-05). |
| Title | attribute of Book | Single text value describing a book (UC-02). |
| Author | attribute of Book | List of author names belonging to a book (UC-02). |
| Barcode | attribute of Copy | Unique scanner code identifying a physical copy (UC-03). |
| Shelf / Shelf location | attribute of Copy | Physical location string of a copy in the library (UC-02, UC-08). |
| Member card | attribute of Member | Card number identifying a member when borrowing (UC-03). |
| Due date | attribute of Loan | Date a borrowed copy must be returned (UC-03, UC-04). |
| Student | discard | Specialisation of `Member` (adds student number, programme, 5-loan / 14-day limits); deferred to Task 3 (UC-01, UC-03). |
| Staff | discard | Specialisation of `Member` (adds department, 10-loan / 30-day limits); deferred to Task 3 (UC-01, UC-03). |
| Fee policy | discard | Pricing rule for overdue fines; introduced as an abstract policy hierarchy in Task 3 (UC-04). |
| Catalogue | discard | Represents the collection of all books in the system, not a standalone domain class (UC-02, UC-08). |
| Notice / Welcome message | discard | Transient notification sent via e-mail or SMS, not persisted as a core domain class (UC-01, UC-07). |
| Payment gateway | discard | External payment service outside the domain model; becomes an infrastructure/port interface later (UC-06). |
| Card (payment card) | discard | Sensitive payment detail processed externally by the payment gateway, not stored by the library (UC-06). |

### Optional Attributes
- `Loan.returnedOn [0..1]`: `null` while the copy is still out on loan; populated when the copy is returned.
- `Member.phone [0..1]`: optional unless the member chooses SMS notifications.

### What Was Discarded and Why
*Catalogue* was discarded because it represents the set of all books managed by the system rather than a distinct entity with its own attributes. *Notice* (and *welcome message*) was discarded because it is a transient message sent over e-mail or SMS rather than a stored domain object. *Payment gateway* and payment *card* were discarded because payment processing is an external infrastructure concern outside the core domain model, while *Student*, *Staff*, and *Fee policy* are intentionally deferred to Task 3's inheritance and policy hierarchy.