---
name: ux-account-and-checkout
description: Map what happens to a person's account, cart, or payment when a task crosses screens or services. Use for registration, recovery, profile changes, checkout, multi-step tasks, and interrupted transactions.
license: MIT
---

# Trace an unfinished transaction

Locate the point where someone has done work but still lacks the result they came for. A customer has picked a delivery slot, follows an email sign-in link on another device, and sees an empty cart. Before drawing a recovery screen, establish what was saved, where it lives, and how the returning customer can prove it is theirs.

Sketch the handoffs in the actual flow. For each one, identify the draft, the service that can confirm the result, and the safe next action. Use these questions where they apply.

**Does this step need an identity?** Keep guest tasks available where the product permits them. At registration, collect only what is needed to open the account. Make sign-in reachable for returning users and support autofill and password managers. Before a provider redirect, retain a validated in-app destination and enough state to resume. Work through cancellation as well as success. If an identity resembles an existing account, use the product's verified linking process before combining data.

State credential requirements before entry and give sign-in failures a recovery route that preserves the identifier safely. If creating an account requires email verification, show which address is waiting, let the person correct it or request another message, and explain what becomes available after verification. Keep pending verification distinct from a usable account.

Use the same unsuccessful-login message for an unknown account and a wrong password. Support keyboard submission and a password visibility control, with current- or new-password autofill matching the task. Let people inspect any required terms without losing the draft. Name external providers on their controls, explain the access requested, and provide a supported alternative when a provider fails or a popup is blocked.

**How does a person regain access?** After a reset request, give the same visible response whether the address is registered or unknown. An expired or used link should lead to a fresh request. For a second factor, explain where to find the challenge, support pasting a code, and expose the recovery methods the service actually accepts. Rate limits and cooldown messages should match real service behavior. Resume the intended task after recovery without storing passwords, verification codes, or payment credentials in the draft.

During second-factor enrollment, offer a usable alternative to scanning a setup code. Confirm that the new method works before reporting it enabled. Give recovery codes a deliberate save step and explain how to replace a lost factor through the supported account flow.

When a reset email is missing, offer delivery guidance and the service's resend path. Keep sign-in reachable, then confirm the completed password change and explain the next sign-in step.

**Who sees an account change?** Distinguish information displayed to others from private settings. Show the audience before a profile edit is committed. Group fields according to what Save actually writes. If reauthentication interrupts a sensitive edit, resume only for the verified account and confirm the new value from the service.

Require the service's reauthentication step for sensitive changes. Make unsaved changes visible when leaving a section, and identify which section saved or failed. For a pending email change, identify the address still active and the one awaiting verification. Place account deletion apart from everyday preferences, explain the concrete loss, and require deliberate confirmation. Check empty profile fields and missing avatars as well as the fully populated view. Keep contact details private unless deliberately published, show editing actions according to permissions, and let people preview or cancel avatar and profile edits.

**What is the buyer agreeing to?** A quick-add control can add a fully specified item. If a variant affects price or stock, identify the variant before adding. Let the buyer edit quantities, remove items, review delivery and fees, and see the payable total before authorizing payment. Split a long task where an answer determines the next step. Going back to edit an address may invalidate a delivery slot while leaving unrelated answers usable.

On a product card, keep its name, image, price, availability, and chosen variant consistent, with separate targets for details and purchase actions. When an anonymous cart meets an existing account cart, explain any merge or conflict and reconcile quantities before checkout.

For add, quantity, and remove actions, show the pending operation and confirm the accepted line items and total. On failure, reconcile with the server and explain which edit did not take effect. After removing a line, move focus to a surviving item or the empty cart's next action.

**Can the person navigate the steps?** For a wizard, name the current step and distinguish completed, available, and blocked steps. Validate the prerequisites of Next, move focus to the new step heading, and let Back preserve safe answers. Offer a review and edit path before commitment. On a branching path, update progress to match the route actually remaining. When someone resumes a saved draft, explain any answers that became invalid.

**What if the response disappears?** Keep the payment attempt associated with its original cart, amount, currency, and checkout session even if the buyer signs in. Ask the order or payment service about that attempt before showing another Pay action.

| Confirmed state | Next screen |
| --- | --- |
| Order placed | Show the order reference and amount paid from the receipt. Subsequent catalog changes apply to future purchases. |
| Payment or order still processing, or status unavailable | Explain that the outcome is being checked. Let the buyer revisit its status. Refreshing or signing in must not initiate a new charge. |
| Attempt failed definitively | Preserve eligible cart details. Show any changed stock, price, or delivery terms and get a new confirmation before charging a revised amount. Repeated submission of the same attempt must be safe on the server. |

For design work, give the user-facing copy at the uncertain handoff and the evidence that permits each next action. For a review, trace one interruption through return and recovery. For implementation, exercise a duplicate activation or lost response in a test environment and inspect the resulting record. A success screen alone cannot establish how many orders were created.
