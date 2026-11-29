#!/usr/bin/env bash
dnf config-manager --set-enabled crb
dnf install -y epel-release
cat > /etc/yum.repos.d/compose.repo <<'EOF'
[baseos-compose]
name=CentOS Stream - BaseOS - Compose
baseurl=https://composes.stream.centos.org/stream-10/production/latest-CentOS-Stream/compose/BaseOS/$basearch/os
gpgcheck=1
repo_gpgcheck=0
enabled=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial-SHA256

[appstream-compose]
name=CentOS Stream - AppStream - Compose
baseurl=https://composes.stream.centos.org/stream-10/production/latest-CentOS-Stream/compose/AppStream/$basearch/os
gpgcheck=1
repo_gpgcheck=0
enabled=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial-SHA256
EOF
