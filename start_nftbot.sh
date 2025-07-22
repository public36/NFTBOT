#!/data/data/com.termux/files/usr/bin/bash

# تشغيل ngrok في الخلفية
echo "🚀 تشغيل ngrok على المنفذ 3000..."
nohup ngrok http 3000 > ngrok.log 2>&1 &

# الانتظار حتى يشتغل ngrok ويظهر الرابط
sleep 5

# عرض رابط ngrok العام
NGROK_URL=$(curl -s http://127.0.0.1:4040/api/tunnels | grep -o 'https://[a-zA-Z0-9./?=_-]*')
if [ -n "$NGROK_URL" ]; then
  echo "🔗 رابط ngrok العام: $NGROK_URL"
else
  echo "❌ لم يتم العثور على رابط ngrok، تحقق من تشغيل ngrok."
fi

# تشغيل السيرفر (index.js)
echo "📡 تشغيل API server..."
nohup node index.js > api.log 2>&1 &
echo "✅ API server started."

# تشغيل البوت (bot.js)
echo "🤖 تشغيل البوت..."
nohup node bot.js > bot.log 2>&1 &
echo "✅ Bot started."