#cloud-config
# Configures basic system packages - full configuration done by Ansible
package_update: true
package_upgrade: true

packages:
  - curl
  - wget
  - unzip
  - nginx
  - php
  - php-fpm
  - php-mysql
  - php-curl
  - php-gd
  - php-mbstring
  - php-xml
  - php-zip
  - php-bcmath
  - php-intl
  - php-cli
  - supervisor

runcmd:
  - systemctl enable nginx
  - systemctl start nginx