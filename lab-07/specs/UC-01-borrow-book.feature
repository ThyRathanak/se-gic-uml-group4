Feature: UC-01 Borrow book
  As a Member
  I want to borrow an available book
  So that I can use library resources.

  Background:
    Given member "s1234" holds a valid university card

  Scenario: Main success scenario
    Given the IdP authenticates card "s1234"
    And copy "C-778" of "Clean Code" is available
    And member "s1234" has no outstanding fine above 10.00
    And copy "C-778" is not reserved for another member
    When member "s1234" borrows copy "C-778"
    Then a loan for member "s1234" and copy "C-778" exists
    And the due date is recorded as 28 days from today
    And copy "C-778" is marked ON_LOAN
    And the member receives the loan confirmation and due date

  Scenario: 2a University IdP rejects the card
    Given the IdP rejects card "s1234"
    When member "s1234" attempts to borrow copy "C-778"
    Then the borrowing request is refused with reason AUTHENTICATION_FAILED
    And no loan is created
    And copy "C-778" remains AVAILABLE

  Scenario: 3a Outstanding fine above the limit
    Given the IdP authenticates card "s1234"
    And member "s1234" owes an outstanding fine of 12.50
    And copy "C-778" is available
    When member "s1234" attempts to borrow copy "C-778"
    Then the borrowing request is refused with reason FINE_LIMIT
    And no loan is created
    And copy "C-778" remains AVAILABLE

  Scenario: 4a Copy reserved for another member
    Given the IdP authenticates card "s1234"
    And member "s9999" has reserved copy "C-778"
    And copy "C-778" is available
    When member "s1234" attempts to borrow copy "C-778"
    Then the borrowing request is refused with reason RESERVED
    And no loan is created for member "s1234"
    And the reservation for member "s9999" remains unchanged
