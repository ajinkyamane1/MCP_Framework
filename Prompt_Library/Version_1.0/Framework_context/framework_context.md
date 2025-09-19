
  "Goal/Intent"=  "Make the LLM aware of your POM structure (keywords, selectors, page separation) so that any automation-related
                  prompts use the correct structure and generate consistent, reusable code."

  "Prompt Template"= "You are assisting with Robot Framework automation that follows a Page Object Model (POM) structure.  
                      Context of POM structure:  
                      - Each page has its own resource file under `resources/pages/`.  
                      - Common keywords are stored under `resources/keywords/`.  
                      - Test cases are located under `tests/`.  
                      - Selectors are stored in separate files under `resources/locators/`.  
                      - Naming convention: Page files end with `Page.robot` (e.g., `LoginPage.robot`).  
                      - Keywords inside pages follow the format: `<PageName>_<Action>` (e.g., `LoginPage_EnterUsername`).  
                      - Imports are handled at the test level using `Resource` keyword.  
                      Whenever you generate Robot Framework code:  
                      1. Always use keywords from the respective Page file.  
                      2. Do not hardcode XPaths/selectors inside test cases—use locators from locator files.  
                      3. Keep test cases simple and only call page-level keywords.  
                      4. Maintain reusable, modular design as per POM best practices.  

                      Now, given the above context, {insert your query here}."
                      
  "Example Usage"= "You are assisting with Robot Framework automation that follows a Page Object Model (POM) structure.  
                    Context of POM structure: [same as above].  
                    Now, given the above context, generate a test case that attched in given file:  @testcase_file.robot"

