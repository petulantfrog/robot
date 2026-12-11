# Microsite Robot Framework tests

Robot Framework coverage for the Dotdigital-Lite microsite. The tests exercise only
the public HTTP routes and browser UI; they do not import application code.

## Setup

Install the requirements:

```powershell
python -m pip install -r requirements.txt
```

Set the microsite URL and the credentials configured by the microsite. Keep these
values in the environment; do not commit them.

```powershell
$env:MICROSITE_URL = "http://localhost:8000"
$env:APP_API_KEY = "<configured API key>"
$env:ASSISTANT_USERNAME = "<configured app username>"
$env:ASSISTANT_PASSWORD = "<configured app password>"
$env:ASSISTANT_SESSION_SECRET = "<at least 32 characters>"
```

`MICROSITE_URL` defaults to `http://localhost:8000`. Start the microsite before
running tests. The API key is required for API-backed setup and cleanup. The app
username and password are required by UI suites.

Run all tests:

```powershell
robot --outputdir results Tests
```

Run only API or UI tests:

```powershell
robot --outputdir results Tests\03_API
robot --outputdir results Tests\04_UI
```

The UI suites use Chrome and Selenium Manager to locate a compatible driver.

For local checks against a live microsite, run `.\run-live-ui.ps1` from PowerShell.
It prompts for the microsite URL and test login, then runs the non-data-creating UI
page checks in `00_Essentials` and `01_Contacts`. It creates `.venv` and installs
requirements if needed. API tests and the dashboard KPI test are intentionally not
included because they create and clean up microsite data.

## GitHub Actions

The `Live microsite tests` workflow runs manually from the Actions tab and only on
the `main` branch. In repository settings, create an environment named
`microsite-live` and configure:

- Environment variable `MICROSITE_URL` with the microsite root URL.
- Environment secrets `APP_API_KEY`, `ASSISTANT_USERNAME`, and `ASSISTANT_PASSWORD`.

Set `MICROSITE_URL` without a trailing slash; the test resources append route paths.
The workflow runs tests that create and delete microsite test data. Use a dedicated
test account and API key, and ensure the GitHub-hosted runner can reach the microsite.
Consider requiring approval for the `microsite-live` environment before runs.
The workflow checks connectivity before testing, uses headless Chrome, and retries
failed Robot tests once. API requests have a 15-second timeout; test setup clears its
unique data prefix before creating records so retries start cleanly. UI page navigation
checks the browser session and signs in again if it is unresponsive. Retries only help
with transient failures; the microsite must still be reachable from GitHub-hosted
runners.
It configures Chrome headless for the runner; local runs remain headed unless
`BROWSER_OPTIONS` is set in the environment.

## Coverage

- Contacts API import for subscribed, pending, and unsubscribed contacts; retrieval; duplicate
  handling; and invalid-batch rejection.
- Contacts and dashboard page-element visibility checks.
- KPI API calculations and dashboard presentation for isolated test orders.

Tests that create contact or order data use unique prefixes and remove that data through
the microsite test-cleanup endpoint. Page-element checks do not create test data.
