// Cau hinh ung dung Express: view engine, session, middleware chung, routes, xu ly loi
const express = require('express');
const session = require('express-session');
const path = require('path');

const { viewLabels } = require('./config/constants');
const viewHelpers = require('./utils/viewHelpers');
const sharedLocals = require('./middleware/locals');
const routes = require('./routes');

const app = express();

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

app.use(express.urlencoded({ extended: true }));
app.use(express.json()); // webhook ngan hang gui du lieu dang JSON
app.use(express.static(path.join(__dirname, 'public')));
app.use(session({
  secret: process.env.SESSION_SECRET || 'dev-secret',
  resave: false,
  saveUninitialized: false,
  cookie: { maxAge: 1000 * 60 * 60 * 24 * 7 }, // 7 ngay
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
