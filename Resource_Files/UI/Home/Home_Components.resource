*** Settings ***
Documentation    Selectors for the microsite dashboard page.


*** Variables ***
${HOME HEADER}=    xpath://main//h1
${REPORTING PERIOD}=    xpath://select[@name="days"]
${TOTAL SALES}=    xpath://*[@data-testid="total-sales"]
${ORDER COUNT}=    xpath://*[@data-testid="order-count"]
${UNIQUE CUSTOMERS}=    xpath://*[@data-testid="unique-customers"]
${AVERAGE ORDER VALUE}=    xpath://*[@data-testid="average-order-value"]
&{DASHBOARD KPI SELECTORS}=    total-sales=${TOTAL SALES}
...                            order-count=${ORDER COUNT}
...                            unique-customers=${UNIQUE CUSTOMERS}
...                            average-order-value=${AVERAGE ORDER VALUE}
