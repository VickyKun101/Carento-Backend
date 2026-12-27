import express, {type Express} from 'express'
import cors from 'cors'
import router from './routes/routes.js'
import { auditMiddleware } from './middleware/audit.middleware.js'

const app:Express = express()

const allowedOrigins = [
  "http://localhost:3000",
  "https://carento-frontend.vercel.app",
  process.env.FRONTEND_URL,
].filter(Boolean) as string[];

app.use(
  cors({
    origin: (origin, callback) => {
      if (!origin || allowedOrigins.includes(origin) || origin.endsWith(".vercel.app")) {
        callback(null, true);
      } else {
        callback(new Error("Not allowed by CORS"));
      }
    },
    credentials: true,
  })
);

// app.use(express.json())
// app.use(auditMiddleware)
// app.use(cors({
//     origin: "http://localhost:3000",
//     credentials: true,
// }))

// Parse JSON request bodies (must come before the routes)
app.use(express.json())
app.use(express.urlencoded({ extended: true }))

app.get('/', (req, res)=> {
res.json({
    message: "Express app started succesfully",
    status:200,
    version: "body-fix-2"
   })
})
app.use('/api/v1', router)

export default app;

// Service file communicates with the database
// route send request to the controller to run bg check and logic
// cors stands for cross origin resource sharing



