FROM bitnami/python:3.10.14

LABEL maintainer=baptiste.bonnaudet@gmail.com

ARG USER=1001

USER root

RUN groupadd $USER && useradd -g $USER $USER

RUN pip3 install pipenv;

COPY Pipfile /app/
COPY Pipfile.lock /app/

WORKDIR /app

RUN pipenv install --system --deploy

COPY src/ /app/

USER $USER:$USER

CMD ["python3", "-m", "boilerplate"]
