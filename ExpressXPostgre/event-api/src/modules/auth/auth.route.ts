import { Router } from "express";
import { authController } from "./auth.controller";

const router = Router()

router.post('/register',authController.register)
router.post('/login',authController.)

export const authRoute = router