// Diem khoi dong: chi khoi dong server, toan bo cau hinh nam trong app.js
require('dotenv').config();
const app = require('./app');

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server chay tai http://localhost:${PORT}`));
