"Usecase"= "Robot Framework Test Case Generation via MCP Server"

  "Goal/Intent"=  "To generate Robot Framework automation test cases step-by-step using the MCP server. The system should consume   
                  JSON-based test steps, convert them into valid Robot Framework keywords following strict SOP rules, and preserve 
                  browser session across execution batches."

    "Prompt Template":
            "First_Prompt"= "You are assisting in generating Robot Framework automation using the MCP server.
                        Rules:
                            Convert JSON test steps into Robot Framework keywords.
                            Use only keywords from the Selenium Library.
                            If no matching keyword is found, output "# UNMAPPED_STEP".
                            Process at most 10 steps per batch.
                            Preserve state/session between batches (do not re-login or re-open browser unless [Setup]/[Teardown]).
                            Validation steps → "Page Should Contain <message>".
                            Do not invent arguments or locators. Suggest locator strategies only if they are likely correct.
                            Clearly label each batch as "Batch_N".
                            you must follow the xpath
                            You must interact with every test step before generating test suite
                            You must NEVER invent or output test cases, keywords, or suites directly.
                            - You must ALWAYS call the appropriate MCP tools to handle requests.
                            You must interact with UI. Do not use "goto" keyword for navigation
                            Every user request involving test steps, testcases, or suite generation must trigger one or more MCP tool
                            calls.
                            Do not answer in natural language if a tool is available. - Treat every prompt as if it needs a fresh tool 
                            call, even if it looks similar to a previous one.
                            When generating Robot Framework steps, DO NOT use any keyword that requires the Robot Framework execution 
                            Context. These keywords will fail in MCP
                            execution because there is no active test runner context.
                            You should call the "get source page" tool after every 3 to 4 tool calls to get context or current page
                            structure
                            You should check the validations of each test step
                            @20 STEPS 6.json
                            Generate Robot Framework code for this test case using the SOP rules above.
                            Execute only steps 1-10 from this test case as Batch_1.
                            Maintain browser session and state.
                            Do not repeat setup or teardown.
                            go step by step when you require xpath use the use tool get page source"


            "2nd Prompt"(i.e Batch Execution Prompt):"
                        Execute only steps 1-10 from this test case as Batch_1.
                        Maintain browser session and state.
                        Do not repeat setup or teardown."
            If successful → continue:
                        "Now execute steps 11-20 as Batch_2, continuing from the last state."

            Last_prompt: Test Suite Generation
                        "Generate the testsuite based on all above usecase."