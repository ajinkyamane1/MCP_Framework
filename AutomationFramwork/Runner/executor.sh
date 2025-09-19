

python -m venv venv
source venv/bin/activate

pip install -r ../requirements.txt

pabot --testlevelsplit --processes 2 --listener RetryFailed:1  ../TestCases/


rm -rf report_data.txt
rm -rf **screenshot**




pause