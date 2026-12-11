---
name: "Robot Framework waits and error messages"
description: "Wait keywords, timeout variables and shared error messages."
applyTo: "**/*.robot,**/*.resource"
---

## Wait keywords

- Always provide `error=` on `Wait Until...` keywords.
- Use a static literal retry interval such as `1s` or `5s` with
  `Wait Until Keyword Succeeds`; do not use a timeout variable in that position.
- Wait for the observable condition instead of using `Sleep`.
- Use `Wait Until Element Is Visible`, `Wait Until Element Is Not Visible`,
  `Wait Until Element Contains`, or `Wait Until Keyword Succeeds` as appropriate.
- `Sleep` is allowed only for a documented input-event race or external timing behavior
  that cannot be observed reliably.

## Error messages

- Reuse variables in `Resource_Files/Global_Test_Resources/Test_Errors.resource`.
- Include concise runtime context before the timeout and error variable:

```robot
Wait Until Element Is Visible    ${element}
...    timeout=${TIMEOUT SHORT}
...    error=Element label: Waited ${TIMEOUT SHORT}: ${ERROR PAGE ELEMENT}
```

- For API response mismatches, include the endpoint or payload and response text.
- For UI waits, include the element or page state and the relevant timeout.
- Do not append `${ENVIRONMENT DETAIL}` manually; include it in the shared error variable.

## Timeouts

- Use `${TIMEOUT SHORT}`, `${TIMEOUT MEDIUM}`, or `${TIMEOUT LONG}`.
- Do not add a timeout variable that is not declared in `Test_Parameters.resource`.
- Use literal durations only for fixed polling intervals.
- Keep timeout values in `Test_Parameters.resource` rather than hardcoding calls.
