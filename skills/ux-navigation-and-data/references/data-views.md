# Choose the view from the question

Try answering the question with three actual records. Include a long name, a missing value, or a tie if any could change the answer.

| The person is trying to… | Preserve this relationship |
| --- | --- |
| Compare candidates | Put each candidate's values under the same labeled attributes. A table makes differences in price, size, or status visible. For a few products with many features, the products can be columns. Keep units consistent and header associations intact when the view scrolls. |
| Recognize one item | A list leaves room for a name and its distinguishing detail. Cards earn their space when appearance is a clue. On either surface, give the detail link and secondary actions separate targets. |
| Notice a change and investigate | Place a measure beside its unit, time period, and useful baseline. A chart can reveal the trend; offer the underlying figures or a text equivalent. Connect a dashboard exception to the records that explain it. Render missing data differently from a measured zero. |
| Read a schedule or reconstruct events | A calendar helps identify gaps and collisions. An agenda is easier to read on a small screen or a crowded day. For a sequence, use an ordered timeline with timestamps and the relevant zone. Grouping by day should respect that same zone. |
| Move work or explore its structure | A board makes queues at each stage visible. Offer a move action that takes no dragging. A tree can show nested ownership; make opening a branch and selecting a node independent. If a few expandable headings suffice, use those. |

Take the hardest comparison to the narrowest supported width. A label that wraps to three lines should stay attached to its value. Check reading and focus order after responsive rearrangement. Reserve dimensions for arriving images and defer heavy offscreen items where useful. If rows are virtualized, verify the selected item still has a usable return target after leaving the view.

## When reading becomes interaction

Specify the controls the chosen view needs, then try them with realistic data.

- **Tables and lists.** Use semantic headers to preserve the meaning of each cell. Put a sort button in the relevant header, expose its active direction, and keep focus on it after sorting. Use a cell-navigation grid only when the task requires that richer interaction. If selection is supported, name row selectors, report how many records are selected, and define whether “Select all” covers the page or the entire result set. Keep selections and bulk actions consistent when sorting or filtering changes the view.
- **Charts and dashboards.** Choose a chart for the relationship being read, such as a trend over time, comparison between categories, or distribution of observations. Name the axes, units, and series, and give important chart details a route that works without hovering or distinguishing colors. Make the time interval and data freshness visible. If one panel fails to refresh, keep other panels usable and identify any retained value as stale.
- **Calendars.** Label the current period, provide period navigation, and offer a route to today. Support keyboard movement between dates, expose the full date and selected state, and let the person reach events on that date. Keep overlapping events discoverable and offer an agenda when a dense grid is difficult to read.
- **Trees.** Expose each node's label, depth, expanded state, and any selection. Use Up and Down through visible nodes, Right to expand or enter a branch, and Left to collapse or return to its parent. Keep focus and selection distinct, and return focus to a visible ancestor if a branch containing it closes.
- **Boards.** Give every card a keyboard-accessible move action with the available destinations. Enforce the same stage restrictions as dragging. Announce the accepted move and keep focus on the card. If the move fails or conflicts with another edit, reconcile to the service's confirmed position and explain the outcome. Use the prior position only when it is still authoritative.
