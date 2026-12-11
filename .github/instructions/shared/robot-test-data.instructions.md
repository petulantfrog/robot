---
name: "Robot Framework test data and cleanup"
description: "Test data placement, numbered variables, setup and teardown rules."
applyTo: "**/*.robot,**/*.resource"
---

## Test data

- Put suite-specific test data in the matching `Resource_Files/Test_Resources/` resource.
- Do not place test data or selectors directly in the test body.
- Number each test data block to match the test case position in the suite.
- Add a comment containing the exact test case name above each numbered block.
- Use role suffixes such as `SETUP`, `TEST`, or `TEARDOWN` when they clarify purpose.
- Unique prefixes make contact and order cleanup unambiguous.
- Shared data belongs in `Test_Parameters.resource` or the matching API resource,
  not in an unrelated suite resource.

Example:

```robot
# Used in test case Import Subscribed Contact And Expect 200 Response
${01 PREFIX}=    03api01subscribed
&{01 TEST CONTACT}=    email=${01 PREFIX}-ada@example.com
...                     first_name=${01 PREFIX} Ada
...                     opt_in_status=subscribed
```

## Composite data

- Declare dictionaries with `&{}` and lists with `@{}`.
- Compose nested dictionaries from named variables rather than flattening values into strings.
- Pass dictionaries as named arguments.

## Setup and teardown

- A test that creates data must clean up its own data in `[Teardown]`.
- A suite safety net does not replace per-test cleanup.
- Suite setup and teardown may share read-only or suite-wide fixtures.
- Import the resource that defines setup or teardown directly in every suite that uses it.
- Call setup and teardown keywords with named arguments.
- Store an identifier at TEST scope only when a later teardown keyword needs it.
- Guard cleanup when an identifier may not have been created after setup or partial test failure.

```robot
IF    $contact_id
    Microsite DELETE Test Data    prefix=${01 PREFIX}
ELSE
    Log    No contact identifier was created; no cleanup identifier was available.
END
```

## Environment data

- Read environment values with OperatingSystem in setup resources or keyword bodies.
- Store environment-independent defaults in `Test_Parameters.resource`.
- Never commit usernames, passwords, API keys, or local URLs.
