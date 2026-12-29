<img src="docker_trixie.svg" alt="docker_trixie" width="120">

# docker-trixie 
docker debian trixie with all rust goodies

Debian Trixie (`node:20-trixie`) with Rust (rustup), Poetry (pipx), the
.NET SDK 10.0, OpenJDK 21, the Android SDK 35 and 36 (`/opt/android-sdk`), proxychains4/redsocks, emacs-nox and the usual dev libraries
(cmake, boost, openssl, sqlite, python3/ruby dev).

## What is in it

| For | Packages |
|-----|----------|
| Languages | Node 20, Rust, Python 3 (pip, venv, Poetry), .NET 10, Java 21, PHP 8.4 (Composer), Go 1.24, Elixir 1.18 |
| Android | SDK platforms 35 and 36, build-tools 35.0.0 and 36.0.0, platform-tools |
| C and C++ | gcc, clang, lld, musl, cmake, ninja, meson, autotools, ccache, protobuf |
| Deploy | ssh, sshpass, rsync, lftp, netcat, ping, dig |
| Databases | clients for PostgreSQL, MariaDB, SQLite, Redis and SQL Server (FreeTDS), with the dev libraries |
| Files and images | zip, 7z, zstd, jq, yq, ImageMagick, webp, poppler, ghostscript, rsvg |
| Libraries | LDAP, Kerberos, ICU, XML, cairo, pango, vips, GTK 3, GLFW, OpenGL |

Not in it, because of the size: browsers for UI tests, ffmpeg, the Android NDK and emulator.

## Usage

Everything runs through the task runner:

```bash
./ask.sh
```

| ID | Task |
|----|------|
| 1 | Build the image `myridia/trixie` |
| 2 | Build without cache |
| 3 | Push `myridia/trixie:latest` to Docker Hub |
| 4 | Shell in the image |
| 5 | Show the image list and size |
| 6 | Remove the image |
| 7 | Clean the containers of this image and the dangling volumes |
| 8 | Clean everything: all containers, dangling volumes, optionally all images |
| 0 | Exit |

The image name can be changed with `DOCKER_TRIXIE_IMAGE`.

The GitHub Actions workflow `.github/workflows/publish_docker.yml` builds and
pushes the same image on every push to `main`.
