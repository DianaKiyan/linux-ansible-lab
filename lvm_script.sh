#!/bin/bash
# 1. Створення Physical Volume
pvcreate /dev/sdb
# 2. Створення Volume Group
vgcreate vg_storage /dev/sdb
# 3. Створення Logical Volume
lvcreate -l 100%FREE -n lv_storage vg_storage
# 4. Форматування FS ext4
mkfs.ext4 /dev/vg_storage/lv_storage
# 5. Монтування
mkdir -p /mnt/storage
mount /dev/vg_storage/lv_storage /mnt/storage

echo "LVM успішно створено та змонтовано!"
