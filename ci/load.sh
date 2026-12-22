#!/usr/bin/env bash
# Builds customers_db from scratch, following the order documented in the README.
# Connection settings come from the standard PG* environment variables.
set -euo pipefail
cd "$(dirname "$0")/../Customers"

run() {
  echo "==> $2"
  psql -X -q -v ON_ERROR_STOP=1 -d "$1" -f "$2" > /dev/null
}

run postgres ddl/01-ddl-customers_db.sql
# 01 does not switch databases before CREATE SCHEMA, so repeat those statements inside customers_db.
echo "==> schemas in customers_db"
grep "^CREATE SCHEMA" ddl/01-ddl-customers_db.sql | psql -X -q -v ON_ERROR_STOP=1 -d customers_db
for f in ddl/0[2-5]-*.sql \
  scripts/functions/ctg_functions.sql scripts/functions/pay_functions.sql \
  scripts/triggers/generic_triggers.sql scripts/triggers/ctg_triggers.sql scripts/triggers/ship_triggers.sql \
  data/sql/catalogs/0*.sql \
  data/sql/customers/customers_20260320.sql data/sql/customers/addresses_20260320.sql \
  data/sql/payments/orders_20260320.sql data/sql/payments/orders_items_20260320.sql \
  data/sql/shipments/06-INSERT-SHIP-COMPANY.sql data/sql/shipments/shipment_orders_20260320.sql; do
  run customers_db "$f"
done

check_totals() {
  psql -X -q -v ON_ERROR_STOP=1 -d customers_db -c 'SELECT pay.update_total_orders();'
  missing=$(psql -X -At -d customers_db -c 'SELECT COUNT(*) FROM pay.orders WHERE total IS NULL;')
  echo "Orders without total: $missing"
  [ "$missing" = "0" ]
}

psql -X -v ON_ERROR_STOP=1 -d customers_db -c 'SELECT ctg.convert_usd_to_cop();'
check_totals

for f in data/sql/customers/customers_20260322.sql data/sql/customers/addresses_20260322.sql \
  data/sql/payments/orders_20260322.sql data/sql/payments/orders_items_20260322.sql \
  data/sql/shipments/shipment_orders_20260322.sql; do
  run customers_db "$f"
done
check_totals

for f in data/sql/payments/orders_variety_20260323.sql data/sql/payments/orders_items_variety_20260323.sql \
  data/sql/payments/orders_update_20260323.sql data/sql/shipments/shipment_orders_variety_20260323.sql; do
  run customers_db "$f"
done
check_totals

for f in data/sql/customers/customers_20260328.sql data/sql/customers/addresses_20260328.sql \
  data/sql/payments/orders_20260328.sql data/sql/payments/orders_items_20260328.sql \
  data/sql/shipments/shipment_orders_20260328.sql; do
  run customers_db "$f"
done
check_totals
