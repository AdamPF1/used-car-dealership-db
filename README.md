# Used Car Dealership Database

A relational database for a used car dealership, designed from an IDEF0 model of how the business buys, services, advertises and sells vehicles. I made it as a faculty project at RAF (Belgrade), based on my experience in a family vehicle sales business.

## What's inside

- **IDEF0 process model** with 7 diagrams, from the context diagram down to vehicle diagnostics and service.
- **MySQL schema** with 20 tables in 3NF, covering buy-back offers, service orders and parts, listings, customer inquiries and sales contracts.

## Process model

The business is split into four main processes:

- **A1 Acquisition**: inspection, valuation and negotiation with the seller
- **A2 Preparation**: diagnostics, mechanical service, cosmetic work and data entry
- **A3 Marketing**: photos, listings and handling customer inquiries
- **A4 Sales**: test drive, negotiation, contract and payment

The diagrams are in [`idef0/IDEF0_used_car_dealership.drawio`](idef0/IDEF0_used_car_dealership.drawio) and open in [draw.io](https://app.diagrams.net). Labels are in Serbian.

## Database

Each process stores its data in its own table:

| Process | Table |
|---|---|
| Acquisition | `otkup` (buy-back) |
| Preparation | `servisni_nalog` (service order), `nalog_deo` (parts used) |
| Marketing | `oglas` (listing), `upit` (inquiry) |
| Sales | `kupoprodajni_ugovor` (sales contract) |

The rest are lookup and reference tables: makes, models, fuel types, statuses, clients, employees, roles, cities, spare parts, ad platforms and financing methods.

## Running it

```bash
mysql -u root -p < schema.sql
```

This creates the `autoplac` schema with all tables. You can also open `schema.sql` in MySQL Workbench.

## Next steps

- [ ] Sample data
- [ ] Analytical queries (margin per vehicle, days on lot, inquiry-to-sale funnel)
- [ ] `CHECK` constraints for prices, mileage and dates

## License

MIT
