// Cau hinh ung dung Express: view engine, session, middleware chung, routes, xu ly loi
const express = require('express');
const session = require('express-session');
const path = require('path');
const MySQLStore = require('express-mysql-session')(session);
const pool = require('./db');

const { viewLabels } = require('./config/constants');
const viewHelpers = require('./utils/viewHelpers');
const sharedLocals = require('./middleware/locals');
const routes = require('./routes');

const app = express();

// Vercel dat server sau proxy: can de cookie 'secure' hoat dong dung
app.set('trust proxy', 1);

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

app.use(express.urlencoded({ extended: true }));
app.use(express.json()); // webhook ngan hang gui du lieu dang JSON
app.use(express.static(path.join(__dirname, 'public')));
// Luu session trong MySQL (khong dung MemoryStore) vi Vercel la serverless:
// moi request co the chay tren instance khac nhau, session trong RAM se bi mat.
const SESSION_MAX_AGE = 1000 * 60 * 60 * 24 * 7; // 7 ngay
const sessionStore = new MySQLStore({
  expiration: SESSION_MAX_AGE,
  clearExpired: true,
  checkExpirationInterval: 1000 * 60 * 60, // don session het han moi gio
  endConnectionOnClose: false,
}, pool); // tu tao bang `sessions` neu chua co

app.use(session({
  secret: process.env.SESSION_SECRET || 'dev-secret',
  resave: false,
  saveUninitialized: false,
  store: sessionStore,
  cookie: {
    maxAge: SESSION_MAX_AGE,
    httpOnly: true,
    sameSite: 'lax',
    secure: process.env.NODE_ENV === 'production',
  },
}));

// Ham va nhan hien thi dung chung cho moi view (vnd(), stars(), nhan trang thai...)
Object.assign(app.locals, viewHelpers, viewLabels);

app.use(sharedLocals);
app.use(routes);

app.use((req, res) => {
  res.status(404).send('Không tìm thấy trang: ' + req.path);
});

// Xu ly loi tap trung (Express 5 tu chuyen loi cua ham async vao day)
// eslint-disable-next-line no-unused-vars
app.use((err, req, res, next) => {
  console.error(err);
  if (res.headersSent) return next(err);
  const detail = process.env.NODE_ENV === 'production' ? '' : ' (' + err.message + ')';
  res.status(500).send('Có lỗi xảy ra, vui lòng thử lại.' + detail);
});

module.exports = app;
