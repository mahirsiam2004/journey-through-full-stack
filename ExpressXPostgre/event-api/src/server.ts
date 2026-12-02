import app from "./app";
import { customConfig } from "./config";
import { pool } from "./config/db";
import { initDatabase } from "./config/initDB";

const main = async () => {
  const port = customConfig.port;

  try {
    const time = await pool.query("SELECT NOW()");
    console.log("Database connected successfully on: ", time.rows[0].now);

    await initDatabase();

    app.listen(port, () => {
      console.log(`server is running on ${port}`);
    });
  } catch (error) {
    console.error(error);
  }
};

main();
