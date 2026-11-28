"""One-time helper: load notebook/data.csv into MongoDB (db: Proj1, collection: Proj1-Data).

Usage:  export MONGODB_URL="mongodb+srv://..."  &&  python scripts/push_data_to_mongodb.py
"""
import os
import sys

import certifi
import pandas as pd
import pymongo

url = os.getenv("MONGODB_URL")
if not url:
    sys.exit("Set the MONGODB_URL environment variable first.")

df = pd.read_csv(os.path.join(os.path.dirname(__file__), "..", "notebook", "data.csv"))
collection = pymongo.MongoClient(url, tlsCAFile=certifi.where())["Proj1"]["Proj1-Data"]

if collection.count_documents({}) > 0:
    sys.exit("Collection Proj1-Data already has data. Aborting to avoid duplicates.")

collection.insert_many(df.to_dict(orient="records"))
print(f"Inserted {len(df)} records.")
