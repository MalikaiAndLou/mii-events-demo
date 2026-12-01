# 002 — Permission sets

Built three sets: Event Coordinator (event CRUD minus delete, expense create/edit), Expense Specialist (event read-only, expense full CRUD), MII Admin (modify all, both objects).

Field-level permissions written explicitly on all seven fields. `ControlledByParent` governs record visibility and grants no field access, so the sets have to carry FLS themselves or the demo dies on a read-only field error.

Deploy: Succeeded, 3 components. Verified present via PermissionSet query.

Not yet assigned to users — that is the next step, and it is where the sharing model gets exercised.
