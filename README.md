# 🧱 E-Market API – Deployment & DevOps

## 📘 Project Overview
The **E-Market API** is a Node.js + Express application designed for managing an online marketplace, including users, vendors, products, orders, reviews, and coupons.  
This final DevOps sprint focuses on **containerization**, **deployment**, **CI/CD**, **monitoring**, and **performance optimization**, making the API ready for production.

---

## 🗓 Duration
**27/10/2025 → 31/10/2025**  
**Mode:** Squad collaboration  
**Goal:** Transform your functional API into a production-ready, containerized, and cloud-deployed application.

---

## 🎯 Objectives
By completing this project, you will:
- 🐳 Containerize your API and MongoDB using **Docker** & **docker-compose**
- 🌍 Manage multiple environments (`dev`, `test`, `prod`)
- ☁️ Deploy your API to a **cloud service** (Heroku, Render, Railway, or AWS EC2)
- 🔁 Set up **CI/CD** with GitHub Actions
- ⚙️ Run the app in production with **PM2**
- 🧠 Apply best practices for **code quality**, **monitoring**, and **performance**
- 📊 Log, monitor, and analyze production performance

---

## ⚙️ Tech Stack
| Category | Tools |
|-----------|--------|
| Backend | Node.js, Express |
| Database | MongoDB, MongoDB Atlas |
| Containerization | Docker, Docker Compose |
| Deployment | Render / Railway / Heroku / AWS EC2 |
| Process Manager | PM2 |
| CI/CD | GitHub Actions |
| Testing | Mocha, Chai, Supertest |
| Quality | ESLint, Prettier |
| Monitoring | Winston, PM2 Logs |
| Optimization | compression, node-cache, MongoDB Indexes |

---

## 🧩 Project Structure
```
E-Market-API/
│
├── src/
│   ├── config/           # Environment & app configuration
│   ├── controllers/      # Business logic
│   ├── models/           # Mongoose schemas
│   ├── routes/           # API routes
│   ├── middlewares/      # Auth, error handling, etc.
│   ├── utils/            # Helpers, loggers
│   └── server.js         # Main entry point
│
├── logs/                 # Winston logs output
├── tests/                # Unit & integration tests
├── Dockerfile
├── docker-compose.yml
├── .env.development
├── .env.test
├── .env.production
└── README.md
```

---

## 🐳 Containerization

### 1. Dockerfile
```Dockerfile
FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install --production
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
```

### 2. docker-compose.yml
```yaml
version: "3.9"
services:
  api:
    build: .
    container_name: emarket_api
    ports:
      - "3000:3000"
    env_file: .env.development
    depends_on:
      - mongo

  mongo:
    image: mongo:6
    container_name: emarket_mongo
    volumes:
      - mongo_data:/data/db
    ports:
      - "27017:27017"

  mongo-express:
    image: mongo-express
    ports:
      - "8081:8081"
    environment:
      ME_CONFIG_MONGODB_SERVER: mongo
volumes:
  mongo_data:
```

### 3. NPM Scripts
```json
"scripts": {
  "docker:up": "docker-compose up --build -d",
  "docker:down": "docker-compose down",
  "start": "node src/server.js"
}
```

Run:
```bash
npm run docker:up
```
> ✅ Starts API, MongoDB, and Mongo Express in containers.

---

## 🌍 Environment Configuration

Create separate `.env` files:

### `.env.development`
```
PORT=3000
MONGO_URI=mongodb://mongo:27017/emarket_dev
JWT_SECRET=dev_secret
NODE_ENV=development
LOG_LEVEL=debug
```

### `.env.production`
```
PORT=3000
MONGO_URI=<your_mongodb_atlas_uri>
JWT_SECRET=<your_secret>
NODE_ENV=production
LOG_LEVEL=info
```

Load environments using `dotenv-flow`:
```bash
npm install dotenv-flow
```

```js
require('dotenv-flow').config();
```

---

## ☁️ Deployment

1. **Choose your platform:**  
   Render / Railway / Heroku / AWS EC2  
2. **Connect MongoDB Atlas**
3. **Deploy API**
   - Use PM2 to manage the process:
     ```bash
     npm install pm2 -g
     pm2 start src/server.js --name emarket-api
     pm2 save
     pm2 startup
     ```
4. **Expose Swagger Docs**
   - Example: `https://emarket-api-production.onrender.com/api-docs`

---

## 🔁 CI/CD (GitHub Actions)

### `.github/workflows/ci.yml`
```yaml
name: CI/CD Pipeline

on:
  push:
    branches: [ "main" ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout Repository
        uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: 20

      - name: Install Dependencies
        run: npm ci

      - name: Run Tests
        run: npm test

      - name: Run ESLint
        run: npm run lint

      - name: Deploy to Render
        if: success()
        run: echo "Deploy step (configure based on your platform)"
```

---

## 📊 Monitoring & Logs

### Winston Configuration
```js
import winston from "winston";

const logger = winston.createLogger({
  level: process.env.LOG_LEVEL || "info",
  transports: [
    new winston.transports.Console(),
    new winston.transports.File({ filename: "logs/app.log" })
  ],
});
```

### PM2 Monitoring
```bash
pm2 logs
pm2 monit
```

### Admin Logs Route
```js
// GET /admin/logs (admin only)
```

---

## ⚡ Performance Optimization
- Enable **HTTP Compression**:
  ```js
  import compression from "compression";
  app.use(compression());
  ```
- Add **MongoDB Indexes** on search/filter fields.
- Implement **Caching**:
  ```js
  import NodeCache from "node-cache";
  const cache = new NodeCache({ stdTTL: 60 });
  ```
- Enable **MongoDB Profiling** for slow queries.

---

## 🧠 Code Quality
```bash
npm install eslint prettier --save-dev
```

### Add Scripts
```json
"scripts": {
  "lint": "eslint .",
  "format": "prettier --write ."
}
```

Run:
```bash
npm run lint
npm run format
```

---

## 📦 Deliverables
✅ Dockerfile + docker-compose.yml  
✅ Cloud deployment (API + Swagger link)  
✅ CI/CD pipeline operational  
✅ PM2 + Winston logs configured  
✅ ESLint + Prettier clean  
✅ README (you’re reading it!)  

---

## 🔗 Example URLs
| Type | Link |
|------|------|
| API Base | https://emarket-api-production.onrender.com |
| Swagger Docs | https://emarket-api-production.onrender.com/api-docs |
| Mongo Express (local) | http://localhost:8081 |

---

## 🎥 Optional Demo
You can record a short screen capture demonstrating:
- Docker startup  
- CI/CD run on GitHub Actions  
- Cloud-deployed API working  

---

## 🧱 Authors
**Members:** Mohammed LATRACH, Ayoub JEBBOURI, Ikram El benallal, Meriem El mecaniqui

---

## 🏁 License
MIT License © 2025 E-Market Team
