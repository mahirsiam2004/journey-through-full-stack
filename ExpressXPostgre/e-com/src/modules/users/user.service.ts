
import { pool } from "../../db";
import type { ICreateUser } from "./user.interface";
import bcrypt from "bcrypt";

const createUserIntoDB = async (payload: ICreateUser) => {
  const { name, email, password } = payload;

  const hashPassword = await bcrypt.hash(password, 10);

  const result = await pool.query(
    `
      INSERT INTO users (name, email, password)
      VALUES ($1, $2, $3)
      RETURNING id, name, email, role, created_at
    `,
    [name, email, hashPassword]
  );

  return result.rows[0];
};



const getUserFromDB = async () =>{
    const result = await pool.query(
        ` SELECT id, name, email, role, created_at
    FROM users`
    )

    return result.rows
}

const updateUserFromDB = async (id: string, payload: any) => {
  const { name } = payload;

  const result = await pool.query(
    `
      UPDATE users
      SET name = $1
      WHERE id = $2
      RETURNING id, name, email, role, created_at
    `,
    [name, id]
  );

  return result.rows[0];
};


const getSingleUserFromDB = async (id:string) =>{


    const result = await pool.query(
        ` SELECT id, name, email, role, created_at
    FROM users WHERE id=$1`,[id]
    )

    return result.rows[0]
}



const getUserByEmailFromDB = async (email: string) => {
  const result = await pool.query(
    `SELECT * FROM users WHERE email = $1`,
    [email]
  );

  return result.rows[0];
};






export const userService = {
  createUserIntoDB,
  getUserFromDB,
  getSingleUserFromDB,
  updateUserFromDB,
  getUserByEmailFromDB,
 
};


