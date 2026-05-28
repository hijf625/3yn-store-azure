# متجر عين | 3YN Store

YouTube Premium subscription storefront — Arabic e-commerce landing page.

## Tech Stack
- **Backend:** Node.js + Express
- **Database:** PostgreSQL
- **Frontend:** React/Vite (compiled), vanilla JS order modal

## Environment Variables

Set these in Azure App Service → Configuration → Application Settings:

| Variable | Description |
|---|---|
| `DATABASE_URL` | PostgreSQL connection string |
| `ADMIN_PASSWORD` | Password for `/admin` dashboard |
| `PORT` | Set automatically by Azure (do not override) |

## Database Setup

Run `init-db.sql` once on your PostgreSQL database to create the `orders` table:

```bash
psql $DATABASE_URL -f init-db.sql
```

## Azure Deployment

### 1. Create Azure App Service
- Runtime: **Node 20 LTS** on **Linux**
- Pricing tier: F1 (Free) or B1+

### 2. Create Azure Database for PostgreSQL
- Create a Flexible Server
- Create a database and copy the connection string into `DATABASE_URL`

### 3. Add GitHub Secrets
In your GitHub repo → Settings → Secrets → Actions, add:
- `AZURE_WEBAPP_NAME` — your App Service name (e.g. `3yn-store`)
- `AZURE_WEBAPP_PUBLISH_PROFILE` — download from Azure Portal → App Service → Overview → Get publish profile

### 4. Deploy
Push to `main` branch — GitHub Actions will automatically deploy to Azure.

## Local Development

```bash
npm install
# Set DATABASE_URL in environment
node server.js
```

Server runs on `http://localhost:8080`

## Admin Panel

Visit `/admin` and enter your `ADMIN_PASSWORD` to view and manage orders.
