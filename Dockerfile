FROM python:3.9.13-bullseye

ENV PYTHONUNBUFFERED=1

# Same as Heroku's buildpack in production.
RUN pip install --no-cache-dir pip==24.0 setuptools==69.2.0 wheel==0.43.0

WORKDIR /code
COPY requirements.txt /code/
RUN pip install --no-cache-dir -r requirements.txt

COPY python-in-edu/ /code/python-in-edu/
WORKDIR /code/python-in-edu
RUN python manage.py collectstatic --noinput

CMD ["gunicorn", "mysite.wsgi"]
