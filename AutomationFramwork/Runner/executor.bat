@REM rmdir /s /q allure-report
@REM rmdir /s /q allure-results
@REM rmdir /s /q pabot_results
rmdir /s /q ..\Screenshots
del /q output.xml
del /q log.html

python -m venv venv
call venv\Scripts\activate.bat

pip install -r ../requirements.txt

pabot --testlevelsplit --processes 2 --listener RetryFailed:1 ..\TestCases\





pause