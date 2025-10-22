Feature: Login Feature 



Given I am in the login page

@smoke
Scenario: Valid Scenario 

When I insert valid email
When I insert valid Password
When I click on login button
Then I should be navigated to the Dashboard

@sanity

Scenario: Invalid Scenario 

When I insert invalid '<email>'
When I insert invalid '<Password>'
When I do not click on login button
Then I should not be navigated to the Dashboard

@smoke 
Scenario Outline:

Examples:
|email        |password   |
|rat@mursa.com|456hgat    |
|mursa@rat.com|887hakh    |
|rrr@mmmm.com |099887ksjhs|