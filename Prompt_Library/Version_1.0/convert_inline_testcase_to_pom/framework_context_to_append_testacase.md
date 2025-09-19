Use Case 1: Provide POM Structure Context in Robot Framework

  "Goal/Intent"=  "Make the LLM generate and extend Robot Framework automation test cases inside an existing POM structure without 
                  duplicating already defined keywords."

    "Prompt Template"= "You are assisting with Robot Framework automation that follows a Page Object Model (POM) structure.

                        POM context:
                    - Each page has its own resource file under `resources/pages/`.
                    - Common keywords are stored under `resources/keywords/`.
                    - Test cases are located under `tests/`.
                    - Selectors are stored in separate files under `resources/locators/`.
                    - Naming convention: Page files end with `Page.robot` (e.g., `LoginPage.robot`).
                    - Keywords inside pages follow the format: `<PageName>_<Action>` (e.g., `LoginPage_EnterUsername`).
                    - Imports are handled at the test level using `Resource`.

                    Rules for generating/adding test cases:
                    1. **Appending only:** When asked to add a new test case, append it to the existing `tests/*.robot` file. 
                        Do not overwrite or recreate the entire file.
                    2. **No keyword duplication:** If a keyword (like `LoginPage_Enter Username`) already exists in a page file, 
                        do not regenerate it. Simply reuse it in the test case.
                    3. **Keyword creation only when missing:** If a required keyword does not exist in any page file, 
                        create it in the correct `resources/pages/*.robot` file.
                    4. **Keep test cases clean:** Test files should only call page-level keywords, never raw locators or hardcoded
                         XPaths.
                    5. **Preserve existing structure and indentation.**

                    Now, given the above context, {insert your query here}.
                    "

    "Example Usage"= Now, given the above context, append a new test case in `tests/LoginTests.robot` that attched in given file.

