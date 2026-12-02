
import { pool } from "../../config/db";
import { hashPasswordFunc } from "../../utils/hashHelper";
import type { Iuser } from "./auth.interface";

const register = async (payload:Iuser)=>{

    const {name,email,password} = payload

    const hashedPassword =await hashPasswordFunc(password)


    const result = await pool.query(`
        
        INSERT INTO users(name,email,password) VALUES(
        
        $1,$2,$3
        
        ) RETURNING id,name,email,role
        
        
        `,[name,email,hashedPassword])

return result.rows[0]

}


export const authService = {
    register,

}