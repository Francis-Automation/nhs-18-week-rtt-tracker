import pandas as pd

# 1. Load the raw hospital waiting list CSV
df = pd.read_csv("rtt_waiting_list.csv")

# 2. Remove accidental duplicate patient records (rows 1010 and 1030)
df = df.drop_duplicates()

# 3. Clean the 'specialty' column so all department names use Title Case
df["specialty"] = df["specialty"].str.title()

# 4. Replace missing (NaN) values in 'weeks_waited' with 0 and convert to integers
df["weeks_waited"] = df["weeks_waited"].fillna(0).astype(int)

# 5. Flag NHS 18-Week RTT breaches (> 18 weeks) using full wording
df["rtt_status"] = "Within Target (<=18 Weeks)"
df.loc[df["weeks_waited"] > 18, "rtt_status"] = "Breach (>18 Weeks)"

# 6. Export the cleaned dataset to CSV without index numbers
df.to_csv("cleaned_rtt_data.csv", index=False)

# 7. Filter active 'Waiting' patients and summarize by specialty
waiting_only = df[df["pathway_status"] == "Waiting"]

specialty_summary = waiting_only.groupby("specialty").agg(
    waiting_patients=("patient_id", "count"),
    avg_weeks_waited=("weeks_waited", "mean")
).reset_index()

print("--- CLEANED NHS 18-WEEK RTT SUMMARY (ACTIVE WAITING LIST) ---")
print(specialty_summary)
