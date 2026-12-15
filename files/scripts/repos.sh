#!/usr/bin/env bash
set -euo pipefail
grep -q '^tsflags=nodocs' /etc/dnf/dnf.conf || echo 'tsflags=nodocs' >> /etc/dnf/dnf.conf
dnf config-manager --set-disabled baseos appstream crb # actually necessary, do not disable.  let epel catch up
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

[crb-compose]
name=CentOS Stream - CRB - Compose
baseurl=https://composes.stream.centos.org/stream-10/production/latest-CentOS-Stream/compose/CRB/$basearch/os
gpgcheck=1
repo_gpgcheck=0
enabled=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial-SHA256
EOF

dnf clean all
dnf makecache
dnf distro-sync -y
dnf install -y epel-release
