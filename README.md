# n8n on Railway – Ready to Deploy

This repo is preconfigured to deploy **n8n** on Railway using Docker.  
Credentials are baked in per your request (you can change them later).

## 🔐 Credentials
- **Username:** `uvgenius62`
- **Password:** `Neeraj@9828`
- **Encryption Key:** `b93a7c0fa5dd6e1827b12f171ae262908569e100bbeb6382efbae35b7952854a`
- **Timezone:** `Asia/Kolkata`

> ⚠️ **Security note:** Credentials are committed in the Dockerfile for convenience.  
> For production, move them to Railway environment variables and regenerate a new encryption key.

## 🚀 Deploy Steps (GitHub → Railway)

1. Create a **new GitHub repository** (public or private).
2. Upload these files (or push via `git`). The important file is `Dockerfile`.
3. Go to **Railway → New Project → Deploy from GitHub Repo** and select your repo.
4. Railway will auto-detect the Dockerfile and build the service.
5. Once deployed, open the **public URL** → log in with the username/password above.

### 📦 Persistence (optional but recommended)
By default, the filesystem on deploys can be ephemeral. To persist workflows & credentials:
1. In your Railway service → **Storage** → **Add Volume** (e.g., `/data`)
2. Add the following env var in the Railway UI:
   - `N8N_USER_FOLDER=/data`
3. Redeploy. Your data will now be stored in the attached volume.

### 🛠 Common Env Vars (set in Railway if needed)
- `N8N_HOST=<your-subdomain>.up.railway.app`
- `N8N_PORT=5678`
- `N8N_PROTOCOL=https`

### 🔁 Updating Credentials
- Edit the values in `Dockerfile` and push → Railway redeploys automatically.
- Or better: remove them from the Dockerfile, set as **Environment Variables** in Railway, and **redeploy**.

### ✅ Health Check (optional)
The Dockerfile includes a commented `HEALTHCHECK`. You can uncomment it for better container monitoring.

---

Made for Abhishek (aka **uvgenius62**) 🛠
