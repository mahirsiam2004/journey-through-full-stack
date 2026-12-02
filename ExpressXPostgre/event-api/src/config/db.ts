import { Pool } from "pg";
import { customConfig } from ".";

export const pool = new Pool({
    connectionString:customConfig.connection_string
})
