python -m venv venv
source venv/bin/activate

pip install -r requirements.txt  

mysql -u root -p < database/schema.sql

python app.py
