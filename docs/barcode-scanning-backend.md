# Barcode scanning: what the backend provides

Built on the backend branch `FF-51` (see its README, section "Barcode databases"). The app (branch `FF-50`) expects exactly this.

## 1. FeatureHub flag

Create the boolean flag **`barcodeScanning`**, off by default, with a **country strategy** (the app sends `country`, `userkey` and `platform`) listing the countries where scanning may be used. It gates the scan icon on *Add food by hand*, the long press on the dashboard's *Add manual* button, and the *Barcode databases* row in Settings. The endpoints themselves only need a signed-in user, not the flag.

## 2. Endpoints

Both need the bearer token and are rate limited (per user, and per IP across accounts). Country codes are ISO 3166-1 alpha-2 in **upper case** (`HU`).

### `GET /api/barcode-databases`

The countries that have a database ready, by name.

```json
[
  {
    "code": "HU",
    "name": "Hungary",
    "sizeBytes": 48211968,
    "productCount": 482013,
    "updatedAt": "2026-12-03T10:00:00+00:00"
  }
]
```

The app shows count, size and date so the user can decide before downloading. Backed by the `barcode_databases` table (migration V20), which the builder tool fills.

### `GET /api/barcode-databases/{code}/download`

The SQLite file, `application/octet-stream`, with `Content-Length` (the app shows progress from it) and Range support. `404` for an unknown code or a country without a file.

## 3. The SQLite file

The app opens it read-only and runs `SELECT * FROM products WHERE code IN (?, ?) LIMIT 1` with the scanned code and the same code left-padded with zeros to 13 digits (UPC-A and EAN-8 are stored as 13 digits).

```sql
CREATE TABLE products(
  code         TEXT PRIMARY KEY,  -- zero padded to 13 digits; a 14 digit GTIN stays as is
  name         TEXT NOT NULL,
  quantity     TEXT,              -- e.g. '500 g'
  product_type TEXT               -- a product type's NAME, e.g. 'Milk (plain or flavored)'; NULL when unsure
) WITHOUT ROWID;
```

`product_type` is a **name**, not an id: ids differ between backend databases, names don't. The app looks the name up in `/api/product-types` and pre-selects it (and its expiry date). Products found on Open Food Facts (not in a database) always come without a type, and the app never guesses one from category text.

## 4. Building the files

`Tools/BarcodeDbBuilder` in the backend reads the Open Food Facts dump once and writes one file per European country, then records them in the `barcode_databases` table. A country with no products gets no file. See the backend README for the command and for the production (Fly volume) step.

## 5. Licence

The data is ODbL. The app shows the attribution on the scan page; keep it in the privacy policy / terms too, and publish the derived databases under ODbL (share-alike).

## 6. Not built yet

- **Update detection:** the app compares `updatedAt` with the build date it stored at download, and shows an "Update available" label and a Settings badge. `updatedAt` must therefore change on every rebuild. Nothing refreshes a downloaded copy automatically.
- Open Food Facts asks API clients to identify themselves; the app sends `User-Agent: FridgeFriend/1.0`. Add a contact address there before release.
