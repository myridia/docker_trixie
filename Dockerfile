FROM node:20-trixie
LABEL maintainer="info@myridia.com"

RUN apt-get update && apt-get upgrade -y 
RUN apt-get install -y \
ack \
autoconf \
automake \
build-essential \
ca-certificates \
ccache \
checkinstall \
clang \
cmake \
composer \
curl \
default-libmysqlclient-dev \
default-mysql-client \
dnsutils \
elixir \
emacs-nox \
erlang-dev \
file \
freetds-bin \
freetds-dev \
gettext \
ghostscript \
git \
gnupg \
golang-go \
imagemagick \
iproute2 \
iptables \
iputils-ping \
jq \
less \
lftp \
libboost-all-dev \
libbz2-dev \
libcairo2-dev \
libclang-dev \
libcurl4-openssl-dev \
libffi-dev \
libfreetype-dev \
libgdbm-dev \
libgif-dev \
libgl1-mesa-dev \
libglfw3-dev \
libglu1-mesa-dev \
libgtk-3-dev \
libicu-dev \
libjpeg-dev \
libjpeg62-turbo-dev \
libkrb5-dev \
libldap-dev \
liblzma-dev \
libmagickwand-dev \
libncurses5-dev \
libncursesw5-dev \
libonig-dev \
libpango1.0-dev \
libpng-dev \
libpq-dev \
libreadline-dev \
librsvg2-bin \
librsvg2-dev \
libsasl2-dev \
libsqlite3-dev \
libssl-dev \
libtiff-dev \
libtool \
libvips-dev \
libwebp-dev \
libxml2-dev \
libxslt1-dev \
libyaml-dev \
libzip-dev \
libzstd-dev \
lld \
meson \
musl-tools \
netcat-openbsd \
ninja-build \
openjdk-21-jdk-headless \
openssh-client \
p7zip-full \
php-bcmath \
php-cli \
php-curl \
php-gd \
php-intl \
php-ldap \
php-mbstring \
php-mysql \
php-pgsql \
php-sqlite3 \
php-xml \
php-zip \
pipx \
pkg-config \
poppler-utils \
postgresql-client \
procps \
protobuf-compiler \
proxychains4 \
python3-dev \
python3-pip \
python3-setuptools \
python3-venv \
qrencode \
redis-tools \
redsocks \
rsync \
ruby-dev \
shellcheck \
socat \
sqlite3 \
sshpass \
tree \
unixodbc-dev \
unzip \
uuid-dev \
webp \
wget \
xz-utils \
yq \
zip \
zlib1g-dev \
zstd

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y 

RUN pipx install poetry && pipx ensurepath

RUN wget https://packages.microsoft.com/config/debian/13/packages-microsoft-prod.deb -O packages-microsoft-prod.deb
RUN dpkg -i packages-microsoft-prod.deb 
RUN apt-get update
RUN apt-get install -y aspnetcore-runtime-10.0 dotnet-sdk-10.0

ENV PATH="/root/.local/bin:$PATH"

ENV ANDROID_HOME=/opt/android-sdk
RUN mkdir -p "$ANDROID_HOME/cmdline-tools" \
 && curl -fsSL -o /tmp/cmdline-tools.zip https://dl.google.com/android/repository/commandlinetools-linux-16111833_latest.zip \
 && unzip -q /tmp/cmdline-tools.zip -d "$ANDROID_HOME/cmdline-tools" \
 && mv "$ANDROID_HOME/cmdline-tools/cmdline-tools" "$ANDROID_HOME/cmdline-tools/latest" \
 && rm /tmp/cmdline-tools.zip \
 && (yes || true) | "$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" --sdk_root="$ANDROID_HOME" \
    "platforms;android-35" "build-tools;35.0.0" \
    "platforms;android-36" "build-tools;36.0.0" "platform-tools"



WORKDIR /app

CMD ["bash"]
