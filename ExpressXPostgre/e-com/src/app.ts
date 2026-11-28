import express, { type Application } from "express"
import { userRoute } from "./modules/users/user.route";

const app:Application = express()
app.use(express.json())


app.use('/api/v1/user',userRoute)




export default app