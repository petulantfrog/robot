---
name: "Microsite UI selectors"
description: "Locator placement and selector readability."
applyTo: "**/*.robot,**/*.resource"
---

## Selector placement

- Reusable locators live in `*_Components.resource` files and must use XPath only.
- Shared login and shell locators live in `UI/Global_UI/UI_Shared_Components.resource`.
- Test suites and test resources must not define reusable page selectors.
- Build parameterized locators inside a keyword with `VAR`.

## Selector style

- XPath is required for every reusable selector.
- Start with a stable section or component anchor:
  `//main`, `//table`, or a named microsite component.
- Prefer semantic tags, visible text, `aria-*`, `role`, `name`, and `data-*` attributes.
- Keep each path as short as is needed for one stable match.
- Do not use positional indices, generated IDs/classes, framework styling classes,
  document-root paths, or deeply nested anonymous containers.
- Compose derived locators from a parent locator instead of repeating the full path.
- Use `contains(@class,"class-name")` for a stable, framework-specific CSS class
  instead of `concat()` and `normalize-space()` unless exact class-token matching is required.
- Do not wrap a single class check in `concat()` merely to enforce token boundaries.

Example:

```robot
${ADD CONTACT MODAL}=    //*[@id="add-contact-dialog"]
${ADD CONTACT MODAL BUTTON}=    ${ADD CONTACT MODAL}//*[contains(text(),"Add contact")]
```

## Matching text

| Function | Use |
|---|---|
| `text()="value"` | Exact text |
| `normalize-space(text())="value"` | Exact text with surrounding whitespace |
| `contains(text(),"value")` | Stable substring text |

Verify reusable locators in the browser console and ensure they match the intended
element state before saving them.
