import express, { type Application } from "express"
import { userRoute } from "./modules/users/user.route";
import { authRoute } from "./modules/auth/auth.route";

const app:Application = express()
app.use(express.json())


app.use('/api/v1/user',userRoute)
app.use('/api/v1/auth/login',authRoute)




export default app