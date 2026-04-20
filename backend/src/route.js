import { Router } from "express";
import { db } from "./config/db.js";

const route = Router();

route.get("/siswa", (_, res) => {
  db.query("SELECT * FROM siswa", (err, results) => {
    if (err) return res.status(500).send(err);
    res.json(results);
  });
});

route.post("/siswa", (req, res) => {
  const { nama, kelas, nis } = req.body;
  db.query(
    "INSERT INTO siswa (nama, kelas, nis) VALUES (?, ?, ?)",
    [nama, kelas, nis],
    (err, results) => {
      if (err) return res.status(500).send(err);
      res.json({ id: results.insertId, nama, kelas, nis });
    },
  );
});

route.delete("/siswa/:id", (req, res) => {
  const { id } = req.params;
  db.query("DELETE FROM siswa WHERE id = ?", [id], (err) => {
    if (err) return res.status(500).send(err);
    res.json({ message: "Siswa deleted successfully" });
  });
});

export default route;
