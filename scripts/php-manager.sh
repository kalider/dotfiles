#!/bin/bash

# Ensure the script is run with root/sudo privileges
if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run this script with sudo (e.g., sudo ./php_manager.sh)"
  exit 1
fi

# Function to install PHP
install_php() {
  echo ""
  echo "--- [ PHP Installation ] ---"
  echo "Select the PHP version you want to install:"
  echo "1) PHP 8.2"
  echo "2) PHP 8.3"
  echo "3) PHP 8.4"
  echo "4) PHP 8.5"
  echo "5) Cancel and return to Main Menu"
  read -p "Enter your choice [1-5]: " inst_choice

  case $inst_choice in
  1) PHP_VER="8.2" ;;
  2) PHP_VER="8.3" ;;
  3) PHP_VER="8.4" ;;
  4) PHP_VER="8.5" ;;
  5) return ;;
  *)
    echo "Invalid choice! Returning to Main Menu..."
    sleep 2
    return
    ;;
  esac

  echo ""
  echo "[Step 1] Cleaning up old conflicting repositories..."
  rm -f /etc/apt/sources.list.d/*ondrej*.list /etc/apt/sources.list.d/*ondrej*.sources
  rm -f /etc/apt/sources.list.d/php.list
  apt-get clean
  apt-get autoremove -y

  echo "[Step 2] Installing Prerequisites..."
  apt-get update
  apt-get install -y apt-transport-https lsb-release ca-certificates curl unzip

  echo "[Step 3] Setting up packages.sury.org repository..."
  curl -sSLo /usr/share/keyrings/deb.sury.org-php.gpg https://packages.sury.org/php/apt.gpg
  OS_CODENAME=$(lsb_release -sc)

  # Fallback to 'noble' (Ubuntu 24.04) if 'resolute' (Ubuntu 26.04) is detected
  if [ "$OS_CODENAME" == "resolute" ]; then
    echo "[!] OS 'resolute' detected. Applying fallback to 'noble'..."
    OS_CODENAME="noble"
  fi

  echo "deb [signed-by=/usr/share/keyrings/deb.sury.org-php.gpg] https://packages.sury.org/php/ ${OS_CODENAME} main" >/etc/apt/sources.list.d/php.list
  apt-get update

  echo "[Step 4] Installing PHP $PHP_VER & Extensions..."
  apt-get install -y \
    php$PHP_VER \
    php$PHP_VER-cli \
    php$PHP_VER-common \
    php$PHP_VER-fpm \
    php$PHP_VER-mysql \
    php$PHP_VER-pgsql \
    php$PHP_VER-zip \
    php$PHP_VER-gd \
    php$PHP_VER-mbstring \
    php$PHP_VER-curl \
    php$PHP_VER-xml \
    php$PHP_VER-bcmath \
    php$PHP_VER-intl

  echo "------------------------------------------------------"
  php$PHP_VER -v
  echo "------------------------------------------------------"
  echo "✅ PHP $PHP_VER installation completed successfully!"
  echo "Press [ENTER] to return to Main Menu..."
  read
}

# Function to select/switch PHP version
select_php() {
  echo ""
  echo "--- [ PHP Version Selector ] ---"

  # Dynamically find installed PHP 8.x versions
  VERSIONS=($(ls /usr/bin/php8.* 2>/dev/null | grep -oP 'php\K8\.[0-9]+' | sort -u))

  if [ ${#VERSIONS[@]} -eq 0 ]; then
    echo "Error: No PHP 8.x versions found on this system."
    echo "Please install a PHP version first."
    echo "Press [ENTER] to return to Main Menu..."
    read
    return
  fi

  echo "Available PHP versions detected:"
  for i in "${!VERSIONS[@]}"; do
    echo "$((i + 1))) PHP ${VERSIONS[$i]}"
  done
  echo "$((${#VERSIONS[@]} + 1))) Cancel and return to Main Menu"

  read -p "Select default PHP version [1-$((${#VERSIONS[@]} + 1))]: " sel_choice

  if [ "$sel_choice" -eq "$((${#VERSIONS[@]} + 1))" ]; then
    return
  fi

  if [[ ! "$sel_choice" =~ ^[0-9]+$ ]] || [[ "$sel_choice" -lt 1 ]] || [[ "$sel_choice" -gt ${#VERSIONS[@]} ]]; then
    echo "Invalid choice! Returning to Main Menu..."
    sleep 2
    return
  fi

  SELECTED_VER="${VERSIONS[$((sel_choice - 1))]}"

  echo "Switching CLI default to PHP $SELECTED_VER..."
  update-alternatives --set php /usr/bin/php$SELECTED_VER
  update-alternatives --set phar /usr/bin/phar$SELECTED_VER
  update-alternatives --set phar.phar /usr/bin/phar.phar$SELECTED_VER

  if [ -x "/usr/bin/phpize$SELECTED_VER" ]; then
    update-alternatives --set phpize /usr/bin/phpize$SELECTED_VER >/dev/null 2>&1
  fi
  if [ -x "/usr/bin/php-config$SELECTED_VER" ]; then
    update-alternatives --set php-config /usr/bin/php-config$SELECTED_VER >/dev/null 2>&1
  fi

  echo "------------------------------------------------------"
  php -v
  echo "------------------------------------------------------"
  echo "✅ Successfully switched to PHP $SELECTED_VER!"
  echo "Press [ENTER] to return to Main Menu..."
  read
}

# Function to install Composer
install_composer() {
  echo ""
  echo "--- [ Composer Installation ] ---"

  # Check if PHP is installed and accessible
  if ! command -v php &>/dev/null; then
    echo "❌ Error: PHP is not installed or not in PATH."
    echo "Composer requires PHP to run. Please install PHP first using Option 1."
    echo "Press [ENTER] to return to Main Menu..."
    read
    return
  fi

  echo "Downloading and installing Composer globally..."
  # Download the installer and pipe it to PHP
  curl -sS https://getcomposer.org/installer | php

  if [ -f "composer.phar" ]; then
    # Move the binary to a global directory
    mv composer.phar /usr/local/bin/composer
    chmod +x /usr/local/bin/composer

    echo "------------------------------------------------------"
    # Run Composer as the original user (not root) to avoid warning messages, if possible
    if [ -n "$SUDO_USER" ]; then
      sudo -u $SUDO_USER composer -V
    else
      composer -V
    fi
    echo "------------------------------------------------------"
    echo "✅ Composer installed/updated successfully!"
  else
    echo "❌ Error: Failed to download composer.phar."
  fi

  echo "Press [ENTER] to return to Main Menu..."
  read
}

# Main Menu Loop
while true; do
  clear
  echo "======================================================"
  echo "              UBUNTU PHP MANAGER TOOL                 "
  echo "======================================================"
  echo "1) Install a New PHP Version"
  echo "2) Switch/Select Default PHP Version (CLI)"
  echo "3) Install/Update Composer globally"
  echo "4) Exit"
  echo "======================================================"
  read -p "Choose an option [1-4]: " main_choice

  case $main_choice in
  1) install_php ;;
  2) select_php ;;
  3) install_composer ;;
  4)
    echo "Exiting PHP Manager. Goodbye!"
    exit 0
    ;;
  *)
    echo "Invalid option. Please try again."
    sleep 1
    ;;
  esac
done
