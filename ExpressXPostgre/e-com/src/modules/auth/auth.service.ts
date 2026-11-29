
import bcrypt from "bcrypt";
import jwt from "jsonwebtoken";
import { userService } from "../users/user.service";
import config from "../../config";

const loginUser = async (payload: {
  email: string;
  password: string;
}) => {
  const { email, password } = payload;

  const user = await userService.getUserByEmailFromDB(email);

  if (!user) {
    throw new Error("User not found");
  }

  const isPasswordMatched = await bcrypt.compare(
    password,
    user.password
  );

  if (!isPasswordMatched) {
    throw new Error("Invalid password");
  }

  const jwtPayload = {
    id: user.id,
    name: user.name,
    email: user.email,
    role: user.role,
  };

  const accessToken = jwt.sign(
    jwtPayload,
    config.jwt_secret,
    {
      expiresIn: config.jwt_expires as jwt.SignOptions["expiresIn"],
    }
  );

  return { user, accessToken };
};

export const authService = {
  loginUser,
};
