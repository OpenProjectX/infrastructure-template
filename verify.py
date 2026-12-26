import json
import sys

env = sys.argv[1]
plan = json.load(sys.stdin)
if plan.get("resource_changes") or plan.get("errored"):
    sys.exit("The starter must remain resource-free")
outputs = plan["planned_values"]["outputs"]
if outputs["tags"]["value"]["Environment"] != env:
    sys.exit("Wrong environment")
print("Checked", outputs["name"]["value"])
