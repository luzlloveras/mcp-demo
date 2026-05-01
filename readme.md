# MCP Demo — CAP Product Backend

A SAP Cloud Application Programming Model (CAP) backend that fetches product data from external APIs via MCP and persists it locally, exposing standard OData v4 endpoints.

## What it does

- Connects to the **food-mcp server** to fetch product data (ingredients, nutrition, categories) from external food APIs
- Stores the fetched data in a local SQLite database via CAP's built-in persistence layer
- Exposes an **OData v4 service** (`CatalogService`) with three entity sets:
  - `Products` — product catalog with title, description, price, stock, and category association
  - `Orders` — orders linked to products with quantity, total price, and status
  - `Categories` — product category definitions

## Project structure

| Path | Purpose |
|------|---------|
| `db/schema.cds` | Domain model (Products, Orders, Categories) under `products.demo` namespace |
| `srv/catalog-service.cds` | OData service definition exposing the domain entities |
| `srv/catalog-service.js` | Service handler — integrates with food-mcp to save fetched products |
| `.claude/settings.local.json` | MCP server configuration (food-mcp) |

## Running locally

```bash
npm install
cds watch
```

The OData service is available at `http://localhost:4004/odata/v4/catalog`.

## MCP integration

The project uses the **food-mcp** server (configured in `.claude/settings.local.json`) as an MCP tool source. Claude can invoke the `save_product_to_cap` tool to fetch product data from the food API and persist it directly into the CAP backend.
