import { createConnection } from "mysql2";

export const db = createConnection({
  host: "localhost",
  user: "root",
  password: "my-secret-pw",
  database: "db_sekolah",
});

export const connectDB = () => {
  return db.connect((err) => {
    if (err) {
      console.log("Failed to connect DB:", err);
      process.exit(0);
    }

    console.log("Connected to DB");
  });
};
