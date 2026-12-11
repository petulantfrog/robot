# Copilot Instructions for this repository

Robot Framework tests for the Dotdigital-Lite microsite. All `.robot` and `.resource`
files must comply with the repository instruction files in
`.github/instructions/shared/`.

## Repository purpose

- Test the microsite through its public HTTP routes and Selenium UI.
- Do not import application code or reference private implementation modules.
- `MICROSITE_URL` defaults to `http://localhost:8000`.
- Credentials and API configuration come from environment variables:
  `APP_API_KEY`, `ASSISTANT_USERNAME`, and `ASSISTANT_PASSWORD`.
- Never commit credentials or environment-specific values.

## Repository layout

```text
Resource_Files/
  API/                         Microsite API keywords and response validation
    API_Setup_Teardown/        Suite HTTP setup and teardown
  Global_Test_Resources/       Shared parameters, errors, and browser lifecycle
  Login/                       Microsite sign-in
  Test_Resources/              Suite-specific test data and template keywords
  UI/                          UI components and actions
Tests/
  03_API/                      Microsite API suites
  04_UI/                       Microsite browser suites
```

## Layering

- `Tests/` contains test cases only.
- `Test_Resources/` contains data and scenario keywords for the matching suite.
- `API/` contains reusable microsite API request and validation keywords.
- `UI/` contains reusable page selectors and browser actions.
- `Login/` and `Global_Test_Resources/` contain suite-independent setup and utilities.
- Dependencies flow from `Tests/` to `Test_Resources/`, API/UI, and global resources.

## Naming and placement

- A suite and its matching data resource share the same name and numeric path:
  `Tests/03_API/02_Analytics/01_Get/01_Get_KPIs.robot`
  and
  `Resource_Files/Test_Resources/03_API/02_Analytics/01_Get/01_Get_KPIs.resource`.
- Numeric prefixes are stable within their functional area.
- Prefix contact and order test data with a unique test identifier so cleanup can remove it safely.
- Put page selectors in `*_Components.resource` files and behavioural keywords in
  `*_Actions.resource` files.
- Keep test data in `Resource_Files/Test_Resources/`; do not place data or selectors in test bodies.

## Setup and cleanup

- API suites call `Generate API Headers` and `Close Microsite API Session`.
- UI suites call `Login To Microsite` or `Login To Microsite And Generate API Headers`
  where API cleanup is needed.
- Every test that creates microsite contact or order data must remove that data through
  `Microsite DELETE Test Data` or a dedicated teardown keyword.
- UI page-element suites create no data.

## Validation

- Run `robot --dryrun --outputdir <temporary directory> Tests/<suite directory>` after
  Robot Framework changes.
- Run `robocop check <changed .robot or .resource files>` when Robocop is available.
- Start the microsite before execution runs; API-backed setup requires `APP_API_KEY`.
- UI suites require `ASSISTANT_USERNAME` and `ASSISTANT_PASSWORD`.
