# Fluent Package 6 changelog

About the past changelog entries, see [CHANGELOG v4](CHANGELOG-v4.md) [CHANGELOG v5](CHANGELOG-v5.md) instead.

## Release v6.1.2 - 2027/01/29

### News

* Update bundled gems
* deb rpm: do not kick auto restart with a stale MainPID (#1173)

### Core component

* ruby v3.4.13
* jemalloc v5.3.1
* OpenSSL 4.1.0 Windows
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.20.1
  * msgpack 1.8.8 (update)
  * oj 3.17.8
  * webrick 1.9.2
  * openssl 4.0.2

### Bundled plugins and gems

* aws-partitions v1.1326.0 (update)
* aws-sdk-core v3.278.0 (update)
* aws-sdk-kms v1.149.0 (update)
* aws-sdk-s3 v1.250.0 (update)
* aws-sdk-sqs v1.135.0 (update)
* aws-sigv4 v1.12.1
* elasticsearch v9.6.0 (update)
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.9
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.4
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.8
* fluent-plugin-opentelemetry 0.5.4
* fluent-plugin-prometheus v2.3.0
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.5.0 (update)
* fluent-plugin-s3 v1.8.6
* fluent-plugin-sigdump v1.0.1
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.2
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v5.0.0
* rdkafka v0.31.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.1.1 (update)
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.3.1
* fluent-plugin-windows-eventlog v0.9.3
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.6

## Release v6.1.1 - 2026/11/26

### News

* Update bundled Ruby to 3.4.13.
  It contains fixes for multiple vulnerabilities in Regexp and String case conversion.
* Update bundled gems
* deb rpm: fixed logrotate failure with missing fluentd.log (#1140)
* deb rpm: remove specs.4.8.gz when installing missing plugins (#1148)
* Update httpclient and td-client for eMudhra CA distrust (#1146)
* linux: do not guard allowed options given with an attached value (#1152)
* rpm: skip auto restart when systemd is not running (#1155)
* deb: do not fail prerm when /etc/default/fluentd is removed (#1157)

### Core component

* ruby v3.4.13 (update)
* jemalloc v5.3.1
* OpenSSL 4.1.0 Windows (update)
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.20.1
  * msgpack 1.8.7 (update)
  * oj 3.17.8 (update)
  * webrick 1.9.2
  * openssl 4.0.2

### Bundled plugins and gems

* aws-partitions v1.1311.0 (update)
* aws-sdk-core v3.272.0 (update)
* aws-sdk-kms v1.145.0 (update)
* aws-sdk-s3 v1.245.2 (update)
* aws-sdk-sqs v1.131.0 (update)
* aws-sigv4 v1.12.1
* elasticsearch v9.5.0
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.9 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.4
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.8
* fluent-plugin-opentelemetry 0.5.4
* fluent-plugin-prometheus v2.3.0
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.1
* fluent-plugin-s3 v1.8.6
* fluent-plugin-sigdump v1.0.1
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.2
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v5.0.0
* rdkafka v0.31.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.1.0
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.3.1
* fluent-plugin-windows-eventlog v0.9.3
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.6

## Release v6.0.6 - 2026/11/24

### News

* Update bundled Ruby to 3.4.13.
  It contains fixes for multiple vulnerabilities in Regexp and String case conversion.
* Update bundled gems
* deb rpm: fixed logrotate failure with missing fluentd.log (#1143)
* deb rpm: remove specs.4.8.gz when installing missing plugins (#1149)
* linux: do not guard allowed options given with an attached value (#1153)
* rpm: skip auto restart when systemd is not running (#1158)
* deb: do not fail prerm when /etc/default/fluentd is removed (#1159)

### Core component

* ruby v3.4.13 (update)
* jemalloc v3.6.0
* OpenSSL 4.1.0 Windows (update)
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.4
  * msgpack 1.8.7 (update)
  * oj 3.17.6
  * webrick 1.9.2
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.234.0
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.208.0
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.9 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.4 (update)
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.8 (update)
* fluent-plugin-opentelemetry 0.5.4
* fluent-plugin-prometheus v2.3.0
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.1
* fluent-plugin-s3 v1.8.6
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.2
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.27.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.1
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.6
* nokogiri v1.19.7 (update)

## Release v6.1.0 - 2026/10/29

### News

* Update bundled Fluentd to v1.20.1
* Update bundled gems
* Changed to keep compatibility with older RHEL 9.x/10.x (#1087, #1088)
* msi: fix broken link to enterprise services (#1078)
* Drop LTO flags on RHEL 10.x and Ubuntu. Note that hardening flags are kept. (#1101)
* msi: add a package for ARM64 Windows (PR #1132)
* msi: stop bundling nokogiri. The winevt_xml parser uses REXML instead, and in_windows_eventlog2 checks bookmarks less strictly. Install nokogiri with `fluent-gem install nokogiri` to keep the previous behavior or to use `parser nokogiri`. (PR #1132)

### Core component

* ruby v3.4.12 (update)
* jemalloc v5.3.1 (update)
* OpenSSL 3.6.3 Windows (update)
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.20.1 (update)
  * msgpack 1.8.5 (update)
  * oj 3.17.7 (update)
  * webrick 1.9.2
  * openssl 4.0.2 (update)

### Bundled plugins and gems

* aws-partitions v1.1298.0 (update)
* aws-sdk-core v3.260.0 (update)
* aws-sdk-kms v1.135.0 (update)
* aws-sdk-s3 v1.235.0 (update)
* aws-sdk-sqs v1.122.0 (update)
* aws-sigv4 v1.12.1
* elasticsearch v9.5.0 (update)
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.8 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.4 (update)
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.8 (update)
* fluent-plugin-opentelemetry 0.5.4 (update)
* fluent-plugin-prometheus v2.3.0 (update)
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.1 (update)
* fluent-plugin-s3 v1.8.6 (update)
* fluent-plugin-sigdump v1.0.1 (new)
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.2 (update)
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v5.0.0 (update)
* rdkafka v0.31.0 (update)
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.1 (update)
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.3.1 (update)
* fluent-plugin-windows-eventlog v0.9.3 (update)
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.6 (update)

## Release v6.0.5 - 2026/09/29

### News

* Update bundled Fluentd to v1.19.4
* Update bundled gems
  * oj: fixed multiple SEGV and leaks.
  * json: fixed CVE-2026-54696
* msi: fixed a broken link to enterprise services on popup window. (#1079)
* rpm: keep compatibility with older RHEL 9.x and 10.x (#1089, #1090)
* rpm deb: disable LTO for RHEL10 and Ubuntu (#1102)

### Core component

* ruby v3.4.11 (update)
* jemalloc v3.6.0
* OpenSSL 3.6.3 Windows (update)
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.4 (update)
  * msgpack 1.8.5 (update)
  * oj 3.17.6 (update)
  * webrick 1.9.2
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.234.0
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.208.0
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.8 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.3
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.7 (update)
* fluent-plugin-opentelemetry 0.5.4 (update)
* fluent-plugin-prometheus v2.3.0 (update)
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.1 (update)
* fluent-plugin-s3 v1.8.6 (update)
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.2 (update)
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.27.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.1 (update)
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.6 (update)
* nokogiri v1.19.4

## Release v6.0.4 - 2026/06/26

### News

* Update bundled Fluentd to v1.19.3
* Update bundled gems
  * It contains fixes for `nokogiri` vulnerabilities (fixed in 1.19.4)
  * Update bundled `rdkafka` to fix segmentation fault
  * It contains fix for `addressable` vulnerability (CVE-2026-35611) which was fixed in 2.9.0. It might be affected if you use `webhdfs`.
  * It contains fix for `faraday` vulnerability (CVE-2026-33637, CVE-2026-54297). It might be affected if you use `opensearch`/`elasticsearch`.
  * It contains fix for `excon` vulnerability (CVE-2026-54171) which was fixed in 1.5.0. It might be affected if you use `opensearch`/`elasticsearch`/`opentelemetry`.
  * It contains fix for `oj` vulnerability (CVE-2026-54500, CVE-2026-54502, CVE-2026-54592).
* msi: fixed a bug that bundled ruby version was out-of-date.

### Core component

* ruby v3.4.9
* jemalloc v3.6.0
* OpenSSL 3.6.1 Windows
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.3 (update)
  * msgpack 1.8.1 (update)
  * oj 3.17.3 (update)
  * webrick 1.9.2
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.234.0
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.208.0
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.7 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.3
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.6 (update)
* fluent-plugin-opentelemetry 0.5.3 (update)
* fluent-plugin-prometheus v2.2.2 (update)
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.0
* fluent-plugin-s3 v1.8.5 (update)
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.1
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.27.0 (update)
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.0
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.5 (update)
* nokogiri v1.19.4 (update)

## Release v6.0.3 - 2026/03/27

### News

* Update Ruby to 3.4.9
  * It contains fix for zlib gem (CVE-2026-27820)
* Update bundled gems
  * It will fix memory leaks with cool.io. (#999)

### Core component

* ruby v3.4.9 (update)
* jemalloc v3.6.0
* OpenSSL 3.6.1 Windows (update)
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.2
  * msgpack 1.8.0
  * oj 3.16.11
  * webrick 1.9.2
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.234.0
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.208.0
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.6 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.3
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.5
* fluent-plugin-opentelemetry 0.5.2 (update)
* fluent-plugin-prometheus v2.2.1
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.0
* fluent-plugin-s3 v1.8.4 (update)
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.1
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.21.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.0
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.2
* nokogiri v1.19.2 (update)

## Release v6.0.2 - 2026/02/27

### News

* Update Ruby to 3.4.8
* Update fluentd to 1.19.2
* Update bundled gems
* rpm: fixed update error if working directory was removed (#955)
* Update aws-sdk-s3 to fix CVE-2025-14762 explicitly
* Update faraday to fix CVE-2026-25765 explicitly
* msi: fixed installation rollback issue when executing maintenance script (#982)

### Core component

* ruby v3.4.8 (update)
* jemalloc v3.6.0
* OpenSSL 3.6.0 Windows
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.2 (update)
  * msgpack 1.8.0
  * oj 3.16.11
  * webrick 1.9.2
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.234.0 (update)
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.208.0 (update)
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.5
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.3
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.5
* fluent-plugin-opentelemetry 0.5.1 (update)
* fluent-plugin-prometheus v2.2.1
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.0
* fluent-plugin-s3 v1.8.3
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.1
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.21.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.0
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.2
* nokogiri v1.18.10

## Release v6.0.1 - 2025/11/11

### News

* Update Ruby to 3.4.7
* Update fluentd to 1.19.1
* Update bundled gems

### Core component

* ruby v3.4.7 (update)
* jemalloc v3.6.0
* OpenSSL 3.6.0 Windows
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.1 (update)
  * msgpack 1.8.0
  * oj 3.16.11
  * webrick 1.9.1
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0
* aws-sdk-core v3.230.0
* aws-sdk-kms v1.110.0
* aws-sdk-s3 v1.197.0
* aws-sdk-sqs v1.101.0
* aws-sigv4 v1.12.1
* elasticsearch v8.19.2 (update)
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.5
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-fluent-package-update-notifier 0.2.3
* fluent-plugin-obsolete-plugins v0.2.2
* fluent-plugin-opensearch v1.1.5
* fluent-plugin-opentelemetry 0.4.0 (update)
* fluent-plugin-prometheus v2.2.1
* fluent-plugin-prometheus_pushgateway v0.2.1
* fluent-plugin-record-modifier v2.2.1
* fluent-plugin-rewrite-tag-filter v2.4.0
* fluent-plugin-s3 v1.8.3
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.1
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0
* mini_portile2 v2.8.9
* prometheus-client v4.2.5
* rdkafka v0.21.0
* ruby-kafka v1.5.0
* systemd-journal v2.1.1
* td-client v3.0.0
* webhdfs v0.11.0

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.2
* nokogiri v1.18.10 (update)

## Release v6.0.0 - 2025/08/29

### News

* Update Ruby to 3.4.5
* Update fluentd to 1.19.0
* Update bundled gems

### Core component

* ruby v3.4.5 (update)
* jemalloc v3.6.0
* OpenSSL 3.5.1 Windows
* OpenSSL 3.0.8 macOS
* gems
  * fluentd v1.19.0 (update)
  * msgpack 1.8.0 (update)
  * oj 3.16.11 (update)
  * webrick 1.9.1 (update)
  * openssl 3.3.0

### Bundled plugins and gems

* aws-partitions v1.1150.0 (update)
* aws-sdk-core v3.230.0 (update)
* aws-sdk-kms v1.110.0 (update)
* aws-sdk-s3 v1.197.0 (update)
* aws-sdk-sqs v1.101.0 (update)
* aws-sigv4 v1.12.1 (update)
* elasticsearch v8.19.0 (update)
* fluent-diagtool v1.0.5
* fluent-plugin-elasticsearch v6.0.0 (update)
* fluent-plugin-fluent-package-notifier v0.1.0 (new)
* fluent-plugin-flowcounter-simple 0.1.0
* fluent-plugin-kafka v0.19.5 (update)
* fluent-plugin-metrics-cmetrics v0.1.2
* fluent-plugin-obsolete-plugins v0.2.2 (new)
* fluent-plugin-opensearch v1.1.5 (update)
* fluent-plugin-prometheus v2.2.1 (update)
* fluent-plugin-prometheus_pushgateway v0.2.1 (update)
* fluent-plugin-record-modifier v2.2.1 (update)
* fluent-plugin-rewrite-tag-filter v2.4.0
* fluent-plugin-s3 v1.8.3 (update)
* fluent-plugin-sd-dns 0.1.0
* fluent-plugin-systemd v1.1.1 (update)
* fluent-plugin-td v1.2.0
* fluent-plugin-utmpx v0.5.0
* fluent-plugin-webhdfs v1.6.0 (update)
* mini_portile2 v2.8.9 (update)
* prometheus-client v4.2.5 (update)
* rdkafka v0.21.0 (update)
* ruby-kafka v1.5.0
* systemd-journal v2.0.0 (update)
* td-client v3.0.0 (update)
* webhdfs v0.11.0 (update)
* fluent-plugin-opentelemetry 0.3.0 (new)
* fluent-plugin-fluent-package-update-notifier 0.2.3 (new)

On Windows

* fluent-plugin-parser-winevt_xml v0.2.8 (update)
* fluent-plugin-windows-exporter v1.0.0
* winevt_c v0.11.2 (update)
* nokogiri v1.18.9 (update)
