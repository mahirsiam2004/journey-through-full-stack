import { pool } from "../../config/db";
import { compareHashPassword, hashPasswordFunc } from "../../utils/hashHelper";
import type { Iuser } from "./auth.interface";

const register = async (payload: Iuser) => {
  const { name, email, password } = payload;

  const hashedPassword = await hashPasswordFunc(password);

  const result = await pool.query(
    `
        
        INSERT INTO users(name,email,password) VALUES(
        
        $1,$2,$3
        
        ) RETURNING id,name,email,role
        
        
        `,
    [name, email, hashedPassword],
  );

  return result.rows[0];
};

const login = async (payload: Iuser) => {
  const { email, password } = payload;

  const user = await pool.query(
    `
        SELECT * FROM users WHERE email= $1
        
        `,
    [email],
  );

  const matchedPassword = await compareHashPassword(
    user.rows[0].password,
    password,
  );

  if (!user || !matchedPassword) {
    const error = new Error("Invalid Email or Password");
    throw error;
  }
};

export const authService = {
  register,
  login,
};
