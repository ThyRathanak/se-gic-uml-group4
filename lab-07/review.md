# Review of Flawed Library Use Case Diagram

## Review Findings

The flawed library draft contains several UML modeling mistakes. The following table identifies each mistake, the rule it violates from the slide checklist, and the proposed correction.

| # | Mistake in library-draft | Rule broken (slide checklist) | Fix |
|---|---|---|---|
| 1 | Database and Kiosk drawn as actors | Actors are external roles only (3). | Remove both; Database is inside the system, and Kiosk is a channel. |
| 2 | Login includes every use case | Include points from the base use case to the included use case (4). | Reverse the relationships: Borrow, Return, etc. → Authenticate. |
| 3 | Scan card, Click borrow, Print receipt | Every use case represents a user goal (2). | Treat these as steps in the Borrow Book scenario. |
| 4 | Pay fine → Calculate fine → Update loan table → Send email chained together | No functional decomposition (4). | Represent the user goal as one use case; put the sequence in an activity diagram. |
| 5 | Return book includes Pay fine | Not every return has a fine. | Pay fine → Return book with `<<extend>>` and condition `[fine outstanding]`. |
| 6 | Generalization triangle points at Student | Triangle points to the parent (4). | Student --|> Member; Staff --|> Member. |
| 7 | Bob (head librarian) drawn as an actor | Model roles, not individual people (3). | Use Librarian; Bob is an instance of that role. |
| 8 | No named boundary; box labelled "Version 3" | Boundary must be named and drawn (1). | Draw a rectangle labelled "Campus Library System". |
| 9 | Email Server positioned on the left | Supporting actors are placed on the right (3). | Move Email Server to the right and connect it to Reserve Book and Reminders. |
| 10 | 14 ellipses, Search unconnected, and no use-case IDs | Diagram should be readable in ten seconds and use IDs (5, 6). | Remove unnecessary use cases, connect Visitor to Search, and add stable UC-nn IDs. |

## Conclusion

The flawed diagram violates important UML use-case modeling principles, including actor identification, system boundaries, use-case granularity, relationship direction, generalization, and diagram readability.

Applying these corrections will produce a cleaner, more understandable UML use-case diagram that follows the slide checklist and UML 2.5.1 conventions.