Use Case 2: Convert Flat Test Case into POM Structure with dictionary-driven test data rules

  "Goal/Intent"=  "Take an existing flat test file as input.
                   Convert it into POM structure automatically.
                   Split things properly into:
                   Tests (clean, readable, only calling keywords)
                   Page files (with UI actions and locators)
                   Locators file (no hardcoded XPaths in keywords/tests).
                   Avoid duplicating keywords if they already exist.
                   Append new test cases into the existing test suite.
                   Enforce dictionary-based data usage (&{my_dict} passed into keywords)"

    "{Prompt}"= "You are assisting with Robot Framework automation.  
                I will provide you with a test case file that is currently written in a flat style with inline steps and locators.  
                Your task is to **refactor this test into a proper POM (Page Object Model) structure**.
                
                Follow these rules:
                1. Test files (`tests/*.robot`) should only contain clean test cases calling page-level keywords, no raw locators or 
                Selenium steps.  
                2. Page files (`resources/pages/*.robot`) should contain keywords for actions (e.g., `LoginPage_EnterUsername`).  
                3. Locators must be extracted into separate files (`resources/locators/*.py`). Keywords should reference these 
                locator variables, not hardcoded XPaths.  
                4. Reuse existing keywords if already defined. Do not duplicate them.  
                5. If a new keyword is needed, add it in the correct page file.  
                6. Append the new test case(s) into the existing test suite without overwriting other test cases.  
                7. Preserve documentation, tags, and variable usage.  

                Additional rules for Test Data:
                8. All input data must come from a **single dictionary variable**.  
                9. Use the format `${my_dict.<key>}` (e.g., `${my_dict.email}`, `${my_dict.password}`, `${my_dict.search_user}`).  
                10. The dictionary must be created in the test case and passed into page-level keywords as an argument.  
                11. Page-level keywords should always extract values from this dictionary (`${data['key']}`).  
                12. Do not use scalar variables like `${EMAIL}`, `${PASSWORD}`, `${URL}` directly in tests or page files.  

                Now, convert the following Robot Framework test case file into POM structure with dictionary-driven test data:

                [PASTE FILE CONTENT HERE]"