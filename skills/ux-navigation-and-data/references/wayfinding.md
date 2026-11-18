# Routes, queries, and return visits

## Getting there

Place a repeated destination where someone can recognize its name on arrival. A small set can stay visible. For a deep hierarchy, try the actual labels in a persistent side navigation or grouped menu. On a narrow screen, give the collapsed menu a named button, expose whether it's open, and verify that it can be closed from the keyboard. Keep essential destinations reachable without hover. Parent links in a breadcrumb help someone who landed directly on an interior page.

Mark the current destination in the navigation and the current page in the breadcrumb. Give each disclosure its own named button and expanded state. Let Escape close the open group and return to its trigger. If a mobile navigation panel blocks the page, contain focus and make the background inert until it closes. Preserve names when a sidebar collapses to icons, and keep a sticky menu from covering the focused destination.

A breadcrumb should follow the content hierarchy. In a sidebar, reveal the branch containing the current page and let long menus scroll. A megamenu can expose a large hierarchy under group headings, with a stacked or disclosed version on narrow screens. Keep Tab movement natural through its links. Name navigation regions when there is more than one.

Make route changes ordinary links. People should be able to open a detail in another tab. For alternate panels about one record, tabs can conserve space if the information is useful one panel at a time. Give tab widgets arrow-key navigation and an obvious selected tab. Keep a normal tab stop for leaving the group. A shortcut palette can speed up commands people already know; provide a visible way to discover those actions.

Associate each tab with its panel and hide inactive panel controls from keyboard navigation. When switching takes noticeable time, let Enter or Space activate a focused tab. In a command palette, focus the query on opening, let arrows inspect matching commands and Enter execute the active one, and use Escape to return to the opener. Show the consequence of a command before running it and handle an empty result set. Keep the standard visible route to each essential action.

Name links for their destination and make links in prose recognizable without color alone. Explain a download or forced new tab before activation. Use buttons for operations that stay on the page. A palette should distinguish destinations from commands and provide recovery if its results cannot load.

## Refining the set

Decide what counts as applying a query. Searching on each keystroke works if results are quick and typing stays uninterrupted. A remote request may need a short debounce and a check that the response still belongs to the latest input. Show the search scope, a clear control, and enough match detail to explain an unexpected result.

For expensive filter combinations, let someone set several conditions before applying. Keep applied choices visible when the filter panel closes. After a change, restart from a valid result position. Announce the new result count while focus stays on the control being used. Offer removal of a restrictive condition when nothing matches. A failed request needs recovery even if there were zero records on the previous screen.

## Loading more and coming back

Choose a loading behavior by trying the person's *second* visit.

| What they need on return | Behavior to specify |
| --- | --- |
| The same slice of a sorted report | Give pages distinct addresses with the allowed filter and sort settings. Break ties consistently. Define whether a shared address reruns a live query or opens an immutable report. |
| Their place in a browsing session | Offer another batch on request. Keep the existing items stable, make the new items reachable, and indicate when the collection ends. Retrying a failed batch should add it once. |
| New arrivals in a feed | Load additional items as needed. When someone is reading older entries, offer new arrivals without pushing the current entry away. Provide a keyboard route to continue or pass the feed. |

Use an action label that predicts whether it fetches more records, expands text in place, or opens a full collection. A long screen may also need a reachable jump back to its heading. For public pages, give separately useful pages their own addresses and consolidate duplicate routes where appropriate.

Expose the current page and whether Previous or Next is available. On append, keep focus stable and offer a route to the first new item. If the continuation control disappears at the end, leave focus at a useful surviving location and announce completion. A jump to the top should move keyboard focus to the destination as well as scroll it, with reduced-motion preferences respected.

For both requested and automatic batches, show pending, failed-with-retry, and exhausted states. Announce additions without moving focus. When an explicit page change replaces the results in place, orient focus at the new results heading or another deliberate destination and identify the new page.

During handoff, put shareable choices in the URL and transient details such as the focused record in navigation history where appropriate. Keep secrets and private free text out of URLs. Test Back after a record is removed or a formerly valid page becomes empty. The person should land at an identifiable neighbor or receive a clear explanation and a route back into the collection.
