# Nepal Address Data

Open data for converting Nepal's old VDC/District/Ward addresses to the new federal system (2017).

## Overview

After Nepal adopted the federal constitution in 2015, the local government structure was reorganized:
- 75 districts → 77 districts (2 new: Nawalparasi East, Rautahat split)
- 3,953 VDCs + 217 Municipalities → 753 Local Levels (Palikas)
- Ward numbers changed (old 1–9 → new 1–32+)

This dataset provides the complete mapping between old and new addresses.

## Live API

Hosted at [shushant.com.np](https://shushant.com.np):

| Endpoint | Method | Description |
|---|---|---|
| `/api/address/zones` | GET | List 14 zones |
| `/api/address/districts?type=new` | GET | 77 new districts (with province) |
| `/api/address/districts?type=old` | GET | 75 old districts |
| `/api/address/vdcs?district=X` | GET | VDCs for a district |
| `/api/address/wards?district=X&fuzzy_key=Y` | GET | Ward numbers for a VDC |
| `/api/address/convert?district=X&fuzzy_key=Y&ward=Z` | GET | **Full conversion** (main endpoint) |
| `/api/address/stats` | GET | Data statistics |

### Example: Convert an old address

```bash
# Get VDCs for Kathmandu
curl "https://shushant.com.np/api/address/vdcs?district=Kathmandu"

# Full conversion (Kathmandu, ward 5 of a specific VDC)
curl "https://shushant.com.np/api/address/convert?district=Kathmandu&fuzzy_key=kathmandu&ward=5"
```

**JavaScript:**
```js
const data = await fetch(
  '/api/address/convert?district=Kathmandu&fuzzy_key=kathmandu&ward=5'
).then(r => r.json());

console.log(data.new_palika);   // Palika name
console.log(data.new_ward);    // New ward number
console.log(data.province);    // Province number
console.log(data.new_district); // New district name
```

## Data Files

| File | Rows | Description |
|---|---|---|
| `data/zones.csv` | 14 | Development zones of Nepal |
| `data/old_districts.csv` | 75 | Pre-2017 districts with Nepali names |
| `data/new_districts.csv` | 77 | Post-2017 districts with province mapping |
| `data/vdcs.csv` | ~5,045 | Village Development Committees with fuzzy keys |
| `data/palikas.csv` | 753 | New local-level governments (Palikas) |
| `data/ward_mapping.csv` | ~81,174 | Complete old ward → new ward mapping |

## Database Schema

See [`schema.sql`](schema.sql) for PostgreSQL CREATE TABLE statements. The tables are prefixed with `addr_` to avoid namespace collisions.

Key table: `addr_ward_mapping` — contains the full conversion from old VDC + ward to new Palika + ward, including province, district, and Nepali names.

## Fuzzy Matching

VDC names use phonetic fuzzy keys (`fuzzy_key` column) for case-insensitive, spelling-tolerant matching. The API tries exact match first, then falls back to district + ward (shortest VDC name).

## Sources

- Government of Nepal, Ministry of Federal Affairs and Local Development
- Nepal Gazette publications
- HLCIT (High Level Commission for Information Technology) codes

## License

[CC0 1.0 Universal](LICENSE) — Public Domain. Use freely for any purpose.
