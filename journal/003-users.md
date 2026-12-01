# 003 ? Demo users and assignments

Three users. Coordinator and Specialist created on Salesforce licenses, consuming both free seats; Admin is the existing System Administrator, so no third user.

Usernames plus-addressed onto the existing domain: `+coordinator` and `+specialist`.

Assignments verified by query:
- Cara Coordinator -> Event_Coordinator
- Sam Specialist -> Expense_Specialist
- Daniel Cadwell -> MII_Admin

MII_Admin on a System Administrator is redundant for capability ? the profile already confers Modify All Data and bypasses sharing. Kept for narrative symmetry, and so the set has a body if the admin profile is ever downgraded.

## Misfires
- `sf data create record` rejects both `--values-file` and `--file`; only inline `--values` works.
- Ids from CLI tables are unreliable here: Event_Coordinator and Expense_Specialist both printed as `0PSjV000004iobWWAQ`. Raw `--json` showed the correct distinct values (V/W/X at position 15). Pull Ids with `--json` from now on.
- The admin username is `dancadwell.40cb0dcbca2b@agentforce.com` ? an extra `b`. An equality match on the demo users' prefix returned nothing; use LIKE.
- Pasted commands repeatedly glued onto the previous line (`--jsonsf data create record`), failing on every flag. Enter before pasting.
- `sf org generate password --on-behalf-of` needs the user in the local auth cache, which data-API users are not. Used anonymous Apex `System.setPassword` instead.
- `Set-Content -Encoding UTF8` writes a BOM, which breaks Apex at line 1 column 1. `-Encoding ascii` for `.apex`. Metadata XML tolerates the BOM, so the earlier deploys were unaffected.
- Passwords set, not committed.
