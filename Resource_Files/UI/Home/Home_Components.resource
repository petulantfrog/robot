*** Settings ***
Documentation    Selectors for the microsite dashboard page.


*** Variables ***
${HOME HEADER}=    //main//h1
${REPORTING PERIOD}=    //select[@name="days"]
${TOTAL SALES}=    //*[@data-testid="total-sales"]
${ORDER COUNT}=    //*[@data-testid="order-count"]
${UNIQUE CUSTOMERS}=    //*[@data-testid="unique-customers"]
${AVERAGE ORDER VALUE}=    //*[@data-testid="average-order-value"]
&{DASHBOARD KPI SELECTORS}=    total-sales=${TOTAL SALES}
...                            order-count=${ORDER COUNT}
...                            unique-customers=${UNIQUE CUSTOMERS}
...                            average-order-value=${AVERAGE ORDER VALUE}
