# docker_trixie

- Image of the Forgejo runner label `docker3`. Workflows in `code/*/.forgejo/workflows/` run in it.
- Android builds: OpenJDK 21 and `ANDROID_HOME=/opt/android-sdk` with platforms 35 and 36, build-tools
  35.0.0 and 36.0.0, platform-tools. Used by `code/stock_check` (`release.yml`). Gradle comes from the project's wrapper.
- JDK stays 21: Gradle 8.9 does not run on newer ones like 25.
- The runner keeps its old copy of the image. After a push, run `docker pull myridia/trixie` on the runner host.
- Do not add `libcurl4-gnutls-dev`: it removes `libcurl4-openssl-dev`. `code/tamuz_desktop` installs it itself.
- System packages are in one `apt-get install` list, one per line, in alphabetical order. Keep it sorted.
