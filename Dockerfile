FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Tokyo

RUN apt-get update && apt-get install -y \
    wget \
    curl \
    python2 \
    python2-dev \
    tzdata

RUN curl https://bootstrap.pypa.io/pip/2.7/get-pip.py | python2 && \
    pip install python-dotenv

RUN useradd -ms /bin/bash user
USER user
ENV HOME /home/user
WORKDIR $HOME

RUN mkdir -p $HOME/sdk && \
    wget https://community-static.aldebaran.com/resources/2.5.5/sdk-python/pynaoqi-python2.7-2.5.5.5-linux64.tar.gz -O /tmp/naoqi.tar.gz && \
    tar -xzf /tmp/naoqi.tar.gz -C $HOME/sdk && \
    rm /tmp/naoqi.tar.gz

COPY show_browser.py $HOME/show_browser.py

CMD ["bash", "-c", "\
  export PYTHONPATH=/home/user/sdk/pynaoqi-python2.7-2.5.5.5-linux64:/home/user/sdk/pynaoqi-python2.7-2.5.5.5-linux64/lib/python2.7/site-packages && \
  python2 /home/user/show_browser.py"]
