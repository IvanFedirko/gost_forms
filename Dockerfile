FROM ubuntu:20.04
LABEL maintainer="Ivan Fedirko <https://github.com/IvanFedirko>"
LABEL org.opencontainers.image.source="https://github.com/IvanFedirko/gost_forms"
LABEL org.opencontainers.image.url="https://github.com/IvanFedirko/gost_forms"
LABEL org.opencontainers.image.documentation="https://github.com/IvanFedirko/gost_forms#readme"
ENV DEBIAN_FRONTEND=noninteractive
RUN set -eux; \
    echo 'Acquire::https::Verify-Peer "false"; Acquire::https::Verify-Host "false";' > /etc/apt/apt.conf.d/99insecure-https; \
    sed -i 's|http://archive.ubuntu.com|https://archive.ubuntu.com|g; s|http://security.ubuntu.com|https://security.ubuntu.com|g' /etc/apt/sources.list && \
    apt-get -o Acquire::Retries=5 -o Acquire::http::Timeout=30 -o Acquire::https::Timeout=30 update && \
    apt-get -y -o Acquire::Retries=5 -o Acquire::http::Timeout=30 -o Acquire::https::Timeout=30 upgrade && \
    echo ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true | debconf-set-selections && \
    apt-get -y -o Acquire::Retries=5 -o Acquire::http::Timeout=30 -o Acquire::https::Timeout=30 install --fix-missing tzdata && \
    echo "Asia/Krasnoyarsk" > /etc/timezone && \
    ln -fs /usr/share/zoneinfo/Asia/Krasnoyarsk /etc/localtime && \
    dpkg-reconfigure -f noninteractive tzdata && \
    apt-get -y -o Acquire::Retries=5 -o Acquire::http::Timeout=30 -o Acquire::https::Timeout=30 install --fix-missing \
        cmake \
        fontconfig \
        g++ \
        git \
        locales \
        ttf-mscorefonts-installer \
        pdftk-java \
        python3 \
        python3-cairosvg \
        rename \
        texlive-fonts-recommended \
        texlive-lang-cyrillic \
        texlive-latex-extra \
        texlive-latex-recommended \
        texlive-xetex \
        wget && \
    locale-gen en_US.UTF-8 && dpkg-reconfigure --frontend=noninteractive locales && update-locale LANG=en_US.UTF-8 && \
    ln -sf /usr/bin/pdftk-java /usr/local/bin/pdftk && \
    mkdir /root/.fonts && \
    cd /root/.fonts && \
    wget --tries=5 --timeout=30 https://raw.githubusercontent.com/IvanFedirko/gost_forms/master/fonts/gost_a.ttf -q -O gost_a.ttf && \
    wget --tries=5 --timeout=30 https://raw.githubusercontent.com/IvanFedirko/gost_forms/master/fonts/gost_ab.ttf -q -O gost_ab.ttf && \
    wget --tries=5 --timeout=30 https://raw.githubusercontent.com/IvanFedirko/gost_forms/master/fonts/gost_abi.ttf -q -O gost_abi.ttf && \
    wget --tries=5 --timeout=30 https://raw.githubusercontent.com/IvanFedirko/gost_forms/master/fonts/gost_ai.ttf -q -O gost_ai.ttf && \
    fc-cache -fv && \
    rm -f /etc/apt/apt.conf.d/99insecure-https && \
    rm -rf /var/lib/apt/lists/*
ENV LC_ALL=en_US.UTF-8
WORKDIR "/root/workdir"
