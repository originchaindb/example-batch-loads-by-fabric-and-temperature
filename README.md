# Batch loads by fabric and temperature

**Laundry services** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3708) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#batch-loads-by-fabric-and-temperature)

**Can we combine these laundry bags?** A laundry desk wants to plan machine loads. Matching the fabric alone could put items with different care instructions into one wash.

Draw a grid. Fabric goes down the side and temperature goes across the top. Only bags in one cell share both instructions.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-batch-loads-by-fabric-and-temperature.git
cd example-batch-loads-by-fabric-and-temperature
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | fabric | degrees | kg |
| --- | --- | --- | --- |
| A | Cotton | 40 | 3 |
| B | Cotton | 40 | 2 |
| C | Cotton | 30 | 4 |
| D | Linen | 30 | 2 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.washing` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT fabric, SUM(kg) AS kg_total
FROM unishop.washing
GROUP BY fabric
ORDER BY fabric;
```

Group by fabric. Cotton appears to be one nine kilo load, but that total hides different settings.

### 2. Answer the question

```sql
SELECT fabric, degrees, SUM(kg) AS load_kg
FROM unishop.washing
GROUP BY fabric, degrees
ORDER BY fabric, degrees;
```

Group by both fabric and degrees. Cotton separates into four kilos at thirty and five at forty. Linen keeps its own group.

```json
[
  {
    "fabric": "Cotton",
    "degrees": 30,
    "load_kg": 4
  },
  {
    "fabric": "Cotton",
    "degrees": 40,
    "load_kg": 5
  },
  {
    "fabric": "Linen",
    "degrees": 30,
    "load_kg": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Add a colour field before using a real sorting plan. Which other details could make two bags incompatible?

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
