FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1
ENV PORT=8080

WORKDIR /app

# Runtime deps:
# - pyTelegramBotAPI provides `telebot`
# - Flask is used for keep-alive web server
# - python-dotenv loads .env
# - psutil, requests used by the bot
RUN pip install --no-cache-dir \
    "pyTelegramBotAPI>=4.0" \
    "Flask>=2.3" \
    "python-dotenv>=1.0" \
    "psutil>=5.9" \
    "requests>=2.31"

COPY VPSWALI.py .

EXPOSE 8080

CMD ["python", "-u", "VPSWALI.py"]

