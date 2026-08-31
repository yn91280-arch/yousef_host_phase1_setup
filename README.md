# 🤖 YOUSEF Bot - Complete Setup

## نظرة عامة

مشروع متكامل يجمع بين:
- **Telegram Bot** (python-telegram-bot)
- **FastAPI Backend** لإدارة البيانات والمستخدمين
- **SQLite Database** لتخزين البيانات

## 📋 المتطلبات

- Python 3.8+
- pip (مدير الحزم)
- Telegram Bot Token (من @BotFather)

## 🚀 التثبيت السريع

### الخيار 1: استخدام سكريبت التثبيت (موصى به)

```bash
# على Linux/macOS
python3 setup.py

# ثم تشغيل التطبيق
bash run.sh
```

```bash
# على Windows
python setup.py

# ثم تشغيل التطبيق
run.bat
```

### الخيار 2: التثبيت اليدوي

#### 1. إنشاء البيئة الافتراضية

```bash
# Linux/macOS
python3 -m venv venv
source venv/bin/activate

# Windows
python -m venv venv
venv\Scripts\activate
```

#### 2. تثبيت المتطلبات

```bash
pip install --upgrade pip
pip install -r requirements.txt
pip install -r backend/requirements.txt
```

#### 3. إنشاء ملف .env

أنشئ ملف `.env` في المجلد الرئيسي:

```env
BOT_TOKEN=your_telegram_bot_token_here
API_PORT=8000
DATABASE_URL=sqlite:///./yousef.db
SECRET_KEY=your-secret-key
DEBUG=True
```

#### 4. تشغيل التطبيق

**Terminal 1 - تشغيل Backend:**

```bash
cd backend
python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

**Terminal 2 - تشغيل Bot:**

```bash
python main.py
```

## 📡 الوصول للتطبيق

بعد التشغيل الناجح:

- **API**: http://localhost:8000
- **Swagger Docs**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc
- **Bot**: ابحث عن البوت على Telegram واستخدمه مباشرة

## 📁 هيكل المشروع

```
yousef_host_phase1_setup/
├── main.py                 # نقطة دخول البوت
├── bot_manager.py         # مدير البوت
├── database.py            # قاعدة البيانات
├── security.py            # الأمان والتشفير
├── requirements.txt       # متطلبات البوت
├── .env                   # ملف الإعدادات
├── run.sh                 # سكريبت التشغيل (Linux/macOS)
├── run.bat                # سكريبت التشغيل (Windows)
├── setup.py               # سكريبت التثبيت
│
├── backend/
│   ├── app/
│   │   ├── main.py        # نقطة دخول FastAPI
│   │   ├── api/           # API endpoints
│   │   ├── models/        # نماذج قاعدة البيانات
│   │   ├── schemas/       # Pydantic schemas
│   │   ├── services/      # منطق الأعمال
│   │   ├── core/          # إعدادات أساسية
│   │   └── db/            # قاعدة البيانات
│   ├── requirements.txt   # متطلبات Backend
│   ├── tests/             # اختبارات
│   ├── alembic/           # هجرات قاعدة البيانات
│   └── docker-compose.yml # Docker configuration
│
├── handlers/              # معالجات البوت
├── templates/             # قوالب البوت
└── data/                  # ملفات البيانات
```

## ⚙️ ملفات الإعدادات

### .env (المجلد الرئيسي)

```env
# Telegram Bot
BOT_TOKEN=your_token_here
BOT_CHAT_ID=

# API
API_HOST=0.0.0.0
API_PORT=8000
DEBUG=True

# Database
DATABASE_URL=sqlite:///./yousef.db

# Security
SECRET_KEY=your-secret-key
```

### backend/.env

```env
DATABASE_URL=sqlite:///./yousef.db
SECRET_KEY=your-secret-key
DEBUG=True
```

## 🔧 أوامر مفيدة

### تشغيل الاختبارات

```bash
cd backend
pytest tests/ -v
```

### هجرات قاعدة البيانات

```bash
cd backend
alembic upgrade head
```

### إنشاء هجرة جديدة

```bash
cd backend
alembic revision --autogenerate -m "description"
```

## 🐛 استكشاف الأخطاء

### المشكلة: "ModuleNotFoundError"

**الحل:**
```bash
# تأكد من تفعيل البيئة الافتراضية
source venv/bin/activate  # Linux/macOS
venv\Scripts\activate     # Windows

# أعد تثبيت المتطلبات
pip install -r requirements.txt
```

### المشكلة: "Connection refused" على port 8000

**الحل:**
```bash
# تحقق من أن المنفذ غير مستخدم
lsof -i :8000  # Linux/macOS
netstat -ano | findstr :8000  # Windows

# استخدم منفذ مختلف
uvicorn app.main:app --port 8001
```

### المشكلة: Bot لا يرد على الرسائل

**الحل:**
- تحقق من صحة BOT_TOKEN في .env
- تأكد من اتصال الإنترنت
- اطلع على سجل البوت: `tail -f bot.log`

## 📚 موارد مفيدة

- [Python Telegram Bot Docs](https://python-telegram-bot.readthedocs.io/)
- [FastAPI Docs](https://fastapi.tiangolo.com/)
- [SQLAlchemy Docs](https://docs.sqlalchemy.org/)
- [Telegram Bot API](https://core.telegram.org/bots/api)

## 📞 الدعم والمساعدة

إذا واجهت أي مشاكل:

1. تحقق من السجلات (`bot.log`, `backend.log`)
2. تأكد من تثبيت جميع المتطلبات
3. تحقق من ملف .env وقيمه
4. أعد تشغيل التطبيق

## 📝 الترخيص

هذا المشروع مفتوح المصدر ومتاح للاستخدام الحر.

---

**تم الإنشاء بواسطة:** GitHub Copilot  
**آخر تحديث:** 2024  
**الحالة:** نشط وجاهز للإنتاج ✓
