# Attention, focus, and status

## How much of the page does this interrupt?

Keep instructions that everyone needs in reading order. If only some readers need background detail, reveal it beside the passage. Give the expander a meaningful label and expose its open state. In a set of disclosures, allow multiple sections to stay open if the task involves comparing their contents.

Use a button in each accordion heading or a native disclosure. Enter and Space should toggle it, and collapsed content should leave the keyboard sequence. For expandable text, keep essential conditions in the visible passage and provide a clear way to collapse it again.

A tooltip can clarify an already named control. Make it reachable from focus as well as hover, dismissible with Escape, and readable while the pointer moves over it. Put links and actions in a deliberately opened panel where the person can reach them. Check whether the panel still fits when text is enlarged and the trigger sits near the edge.

Associate supplementary tooltip text with its trigger. For a popover with controls, define where keyboard focus enters, how Escape and outside interaction dismiss it, and whether an edit commits or is discarded. Restore focus to a useful location after dismissal.

Give touch users an inline or tap-accessible route to the same help. Expose a popover trigger's open state and let keyboard focus enter and leave its contents naturally when the panel is nonmodal.

If work on the underlying page can continue, keep both surfaces usable. A side panel for inspecting a recording can leave the playlist operable. If a decision must be resolved before continuing, use a named modal dialog. Choose a sensible initial focus target, contain the keyboard sequence, and make the rest of the page inert. Provide an exit and decide what happens to pending edits on dismissal. A change in screen width can change which behavior a drawer needs.

Offer a visible cancel or close control and Escape dismissal for ordinary dialogs. If dismissing would lose work, resolve that explicitly. For a destructive confirmation, give the safe action an easy keyboard path.

At large text sizes, make long dialog contents scroll while keeping the exit reachable.

Close the surface and follow focus. If the original trigger still exists, return there. If the action removed its own item, find a surviving neighbor or the next meaningful control. When the last item disappears, the new empty view needs a useful place to land.

## What information can the interface confirm?

| Evidence available | What to show |
| --- | --- |
| A request started | Mark the affected control or region busy. Use a percentage only for work with a trustworthy denominator. When the geometry is known, placeholders can reserve space during loading. Keep them quiet for assistive technology and honor reduced motion. |
| The request succeeded with no results | Offer the action that fits this particular empty state: create a first item, loosen a search, or leave a finished queue. On fetch failure, explain how to retry. |
| Someone can continue without reading the message | A brief acknowledgment can suffice. Announce the outcome once, leave focus in place, and keep its meaning clear without color. Use existing design tokens for status colors. |
| Someone must act or may need the information later | Place a persistent explanation at the affected item or in another predictable location. Give the remedy there. A disappearing toast is easy to miss while reading elsewhere. |
| Someone must decide what may run | Explain the effect of allowing or refusing each optional category. Make either choice reachable, remember it, and offer a way to change it. Check which resources actually load before and after a preference changes. |

For measured progress, expose the value, total, and label to assistive technology. For an indeterminate task, communicate that it is still running without inventing a percentage. Loading placeholders should have no actionable controls and should end in content, an explanation, or recovery. Show urgent errors promptly while keeping routine announcements quiet enough for someone to finish reading.

For staged progress, distinguish the current step, completed work, and what remains. During a long or stalled operation, provide a truthful update and cancellation or recovery where the service supports it.
