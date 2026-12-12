@echo off
:: Batching files of the same type or sequence

echo Starting CSV to JSON conversion...
call csv_to_json.bat

echo Running pre-translation processing...
python scripts/pretranslate_process.py --import_back

echo Importing JSON to database...
python scripts/import_db_json.py

echo Process complete.
pause