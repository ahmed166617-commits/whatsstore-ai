FROM python:3.12-slim
RUN useradd -m -u 1000 app && pip install --no-cache-dir "telethon==1.40.0" "aiohttp>=3.9,<4"
WORKDIR /app
RUN python -c "import urllib.request,hashlib;d=urllib.request.urlopen('https://drive.usercontent.google.com/download?id=1Hti3ZijyzqtbZNoxeO3ogDzrDG8jc_dr&export=download&confirm=t').read();assert hashlib.sha256(d).hexdigest()=='98c12dfbbb6576c30bacd12c360984109ecc4581c177ed5c2e3cc3a0d6b4520c','bad download';open('/tmp/c.tgz','wb').write(d)" && tar xzf /tmp/c.tgz && rm /tmp/c.tgz && chown -R app /app
ENV WATCHLIST_FILE=/tmp/watchlist.json EXCLUDE_CHAT_IDS=-5495958041 PUBLIC_WATCH=true DISCOVERY=true PYTHONUNBUFFERED=1
USER app
CMD ["sh", "-c", "HEALTH_PORT=${PORT:-10000} exec python -m monitor.app"]
