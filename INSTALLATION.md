# 📦 دليل التثبيت المفصل

## المتطلبات

- Windows 7+ أو macOS 10.9+ أو Linux
- Python 3.8 أو أحدث
- الاتصال بالإنترنت
- Telegram Account
- Bot Token من @BotFather

## الخطوات

### 1. الحصول على Bot Token

1. افتح Telegram وابحث عن `@BotFather`
2. أرسل `/start`
3. أرسل `/newbot`
4. اتبع التعليمات
5. انسخ التوكن (مثل: `123456:ABC-DEF1234ghIkl-zyx57W2v1u123ew11`)

### 2. تنزيل المشروع

```bash
# إذا لم تنزله بعد
git clone https://github.com/yn91280-arch/yousef_host_phase1_setup.git
cd yousef_host_phase1_setup
```

### 3. تثبيت Python

**على Windows:**
- اذهب إلى https://www.python.org/
- حمّل أحدث نسخة
- **تهم جداً:** ✓ اختر "Add Python to PATH" عند التثبيت
- أنهِ التثبيت

**على macOS:**
```bash
brew install python3
```

**على Linux:**
```bash
sudo apt-get install python3 python3-pip
```

### 4. إنشاء ملف .env

**على Windows (PowerShell):**
```powershell
echo "BOT_TOKEN=YOUR_TOKEN_HERE" > .env
echo "API_PORT=8000" >> .env
echo "DEBUG=True" >> .env
```

**على Linux/macOS:**
```bash
cat > .env << EOF
BOT_TOKEN=YOUR_TOKEN_HERE
API_PORT=8000
DEBUG=True
EOF
```

**أو بدون سطر أوامر:** استخدم محرر النصوص (Notepad, VS Code, etc) وأنشئ ملف `.env` بالمحتوى أعلاه

### 5. تشغيل التثبيت التلقائي

**Windows:**
```cmd
python setup.py
```

**Linux/macOS:**
```bash
python3 setup.py
```

### 6. تشغيل التطبيق

**Windows:**
```cmd
run.bat
```

**Linux/macOS:**
```bash
bash run.sh
```

## التحقق من النجاح

### ✓ البوت
- افتح Telegram
- ابحث عن البوت الذي أنشأته
- أرسل `/start`
- يجب أن يرد البوت برسالة ترحيب

### ✓ API
- افتح في المتصفح: http://localhost:8000
- أو الذهاب إلى: http://localhost:8000/docs
- يجب أن ترى واجهة Swagger

## استكشاف الأخطاء

### الخطأ: "Python is not installed"

**الحل:**
```bash
# تحقق من التثبيت
python --version

# إذا لم يعمل، أعد تثبيت Python وتأكد من اختيار "Add to PATH"
```

### الخطأ: "No module named 'telegram'"

**الحل:**
```bash
# تأكد من تفعيل البيئة الافتراضية
venv\Scripts\activate  # Windows
source venv/bin/activate  # Linux/macOS

# أعد تثبيت المتطلبات
pip install -r requirements.txt
```

### الخطأ: "Connection refused on port 8000"

**الحل:**
- تأكد من عدم تشغيل شيء آخر على المنفذ 8000
- أو غير المنفذ في .env: `API_PORT=8001`

### الخطأ: Bot لا يرد

**الحل:**
1. تحقق من BOT_TOKEN في .env
2. تأكد من البوت نشط على BotFather
3. اطلع على bot.log لمعرفة السبب

## أوامر مفيدة

### إيقاف التطبيق

**Windows:**
- أغلق النوافذ المفتوحة

**Linux/macOS:**
```bash
# اضغط Ctrl+C في الطرفية

# أو عثر على العملية وأوقفها
ps aux | grep "python\|uvicorn"
kill -9 PID_NUMBER
```

### مشاهدة السجلات

```bash
# Bot logs
tail -f bot.log

# Backend logs
tail -f backend.log
```

## الخطوات التالية

1. عدّل `main.py` لإضافة المزيد من الأوامر
2. أضف قاعدة بيانات باستخدام Backend API
3. اختبر البوت مع مستخدمين حقيقيين
4. نشّر على سيرفر (Heroku, DigitalOcean, AWS, etc)

---

**تم! 🎉 الآن تطبيقك يعمل بنجاح!**
