#!/bin/bash
# Оновлюємо пакети
sudo apt update -y
sudo apt install git build-essential cmake -y

# Завантажуємо майнер
git clone https://github.com/xmrig/xmrig.git
cd xmrig
mkdir build && cd build

# Компілія майнера
cmake ..
make -j$(nproc)

# Запуск майнінгу
./xmrig -o pool.supportxmr.com:443 -u 43YpYxUp38G3ebyX1awu9G3WpnK6xW3LpVKGXPmaiLziW4PyU36wLzdh1UwzXe1SPHDHWZZh9sFqtikhmwqdeqSgPzN5eJt -k --tls --rig-id RAILWAY1
