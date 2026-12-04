import type { RequestHandler } from "express";
import { authService } from "./auth.service";

const register: RequestHandler = async (req, res) => {
  try {
    const result = await authService.register(req.body);

    res.status(201).json({
      message: "this is from controller",
      result: result,
    });
  } catch (error) {
    console.log(error);
  }
};


const login:RequestHandler = async (req,res) => {
  try {


    const result = await authService.login(req.body)
    res.send(result)

    
  } catch (error) {
    console.log(error)
  }
}


export const authController = {
  register,
};
