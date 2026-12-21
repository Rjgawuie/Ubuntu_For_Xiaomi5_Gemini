#!/bin/bash

if [ ! -f ./initrd.img ]; then
  echo "Copy initrd.img from Gemini device first!"
  exit 1
fi
if [ ! -f ./rootfs-uuid.txt ]; then
  echo "Copy System partition uuid to rootfs-uuid.txt!"
  exit 1
fi

mv ./initrd.img ./initrd.bak
rm -f ./*.img ./*.dtb ./*.gz ./kernel-dtb-*
mv ./initrd.bak ./initrd.img

cp ../linux/arch/arm64/boot/Image.gz ./Image.gz
cp ../linux/arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini.dtb ./jdi.dtb
cp ../linux/arch/arm64/boot/dts/qcom/msm8996-xiaomi-gemini-lgd-td4322-dynamic.dtb ./lgd.dtb

cat Image.gz jdi.dtb > kernel-dtb-jdi
cat Image.gz lgd.dtb > kernel-dtb-lgd

ROOT_UUID="$(cat ~/Ubuntu_For_Xiaomi5_Gemini/boot/rootfs-uuid.txt)"
echo "ROOT_UUID: $ROOT_UUID"

python3 ./mkbootimg/mkbootimg.py \
  --header_version 0 \
  --base 0x80000000 \
  --kernel_offset 0x00008000 \
  --ramdisk_offset 0x01000000 \
  --tags_offset 0x00000100 \
  --pagesize 4096 \
  --second_offset 0x00f00000 \
  --ramdisk initrd.img \
  --cmdline "console=tty0 root=UUID=$ROOT_UUID rw loglevel=3 splash" \
  --kernel kernel-dtb-jdi \
  --output boot-jdi.img

python3 ./mkbootimg/mkbootimg.py \
  --header_version 0 \
  --base 0x80000000 \
  --kernel_offset 0x00008000 \
  --ramdisk_offset 0x01000000 \
  --tags_offset 0x00000100 \
  --pagesize 4096 \
  --second_offset 0x00f00000 \
  --ramdisk initrd.img \
  --cmdline "console=tty0 root=UUID=$ROOT_UUID rw loglevel=3 splash isolcpus=1 nohz_full=1 rcu_nocbs=1" \
  --kernel kernel-dtb-lgd \
  --output boot-lgd.img
