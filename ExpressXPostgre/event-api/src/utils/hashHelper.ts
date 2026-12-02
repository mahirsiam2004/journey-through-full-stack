import bcrypt from "bcrypt";

export const hashPasswordFunc = async (password: string) => {
  const result = await bcrypt.hash(password, 10);

  return result;
};

export const compareHashPassword = async (
  hasdedpassword: string,
  userPassword: string,
) => {
  const result = await bcrypt.compare(hasdedpassword, userPassword);
  return result;
};
