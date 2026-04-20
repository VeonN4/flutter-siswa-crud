import app from "./app.js";
import { connectDB } from "./config/db.js";

const PORT = 3000;

connectDB();
app.listen(PORT, () => {
  console.log(`Listening on http://localhost:${PORT}`);
});
