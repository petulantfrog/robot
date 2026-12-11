---
name: "Microsite UI actions"
description: "Components/Actions split and Selenium interaction patterns."
applyTo: "**/*.robot,**/*.resource"
---

## Components and actions

- `*_Components.resource` contains selector variables only.
- `*_Actions.resource` contains browser behavior and imports the matching components resource.
- Shared page elements belong in `UI/Global_UI/UI_Shared_Components.resource`.
- Shared navigation, loading, and input behavior belongs in
  `UI/Global_UI/UI_Navigation.resource`.
- Components must not import Actions or contain keywords.

## Interaction patterns

- Use `Load Page And Validate Element` before feature interactions.
- Use `Input Text In Element` for text entry through the shared wait and error behavior.
- Add `error=` to visibility and process waits.
- Probe optional state with `Run Keyword And Return Status`, then branch.
- Retry only a focused operation that can race the UI, such as a click or modal close.
- Do not retry the complete test flow.
- Close browsers through `Ensure All Browsers Closed` or suite teardown.
