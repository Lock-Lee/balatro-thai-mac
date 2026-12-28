# Balatro ภาษาไทยสำหรับ Mac

มอดภาษาไทยสำหรับ Balatro เวอร์ชัน Steam บน Mac พร้อมเว็บช่วยหาคู่คอมโบโจ๊กเกอร์

- **ดาวน์โหลดมอด:** [Balatro-Thai.dmg](https://lock-lee.github.io/balatro-thai-mac/Balatro-Thai.dmg)
- **เว็บหาคู่คอมโบ:** https://lock-lee.github.io/balatro-thai-mac/

## มอดภาษาไทย

- คำอธิบายการ์ดภาษาไทยที่เขียนใหม่ให้อ่านเข้าใจง่าย
- ฟอนต์มีหัว ช่องไฟกว้าง สระและวรรณยุกต์ไม่ชนกัน
- ชื่อโจ๊กเกอร์ ไพ่ทาโรต์ และบอสเป็นภาษาอังกฤษ เพื่อให้ค้นหาไกด์ได้
- เพิ่มภาษาไทยเป็นอีกหนึ่งภาษา ภาษาอื่นในเกมยังใช้ได้ตามเดิม

### วิธีที่ 1: ไฟล์ DMG

1. โหลด [Balatro-Thai.dmg](https://lock-lee.github.io/balatro-thai-mac/Balatro-Thai.dmg) แล้วลาก **Balatro Thai** ใส่ Applications
2. เปิด **Balatro Thai** แล้วกด "ติดตั้ง" แอปจะสำรองเซฟและติดตั้งมอดให้เอง
3. ในเกมกดปุ่มภาษามุมขวาล่าง เลือก **ไทย** (ทำครั้งเดียว)

แอปนี้ไม่ได้ลงทะเบียนกับ Apple ถ้า Mac ไม่ยอมให้เปิด ไปที่ **System Settings > Privacy & Security** เลื่อนลงล่าง กด **Open Anyway** แล้วเปิดใหม่

### วิธีที่ 2: คำสั่งเดียว

วางใน Terminal แล้วกด Return จะติดตั้งมอดและสร้างแอปให้ครบ ไม่ติดคำเตือนของ Mac

```bash
curl -fsSL https://lock-lee.github.io/balatro-thai-mac/setup.sh | bash
```

### เล่นครั้งต่อไป

เปิด **Balatro Thai** จาก Applications, Launchpad หรือ Spotlight ได้เลย แอปจะเปิด Steam ให้ถ้ายังไม่ได้เปิด ถ้ากด Play ใน Steam จะได้เกมปกติที่ไม่มีภาษาไทย

แอปดาวน์โหลด [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector) v0.10.0 จาก GitHub และตรวจ checksum ก่อนใช้ เซฟเดิมสำรองไว้ที่ `~/Library/Application Support/Balatro Thai/save-backup` ถอนมอดได้ด้วย `mod/uninstall.sh` (ไม่แตะเซฟ)

## เว็บหาคู่คอมโบ

เลือกโจ๊กเกอร์ 1 ใบจาก 150 ใบ แล้วดูว่าเข้ากับใบไหน เพราะอะไร ควรลงมือแบบไหน และทีม 5 ใบที่ควรจัด มีเครื่องคำนวณแต้มในหน้าเดียวกัน

หน้าเว็บไม่มีรูปจากเกม ถ้าอยากเห็นรูปการ์ดจริง ให้เลือกไฟล์ `Balatro.love` จากเกมที่คุณซื้อเอง เลือกครั้งเดียว รูปจะถูกจำไว้ในเบราว์เซอร์ของคุณเท่านั้น ไม่อัปโหลดไปไหน

## ช่วยแก้คำแปล

แก้ที่ `src/th_TH.lua` แล้วรัน `bash tools/package.sh` สคริปต์จะจัดตำแหน่งสระและวรรณยุกต์ให้ฟอนต์ของมอด และสร้าง DMG กับ zip ใหม่ (ต้องมี Python, zip และ genisoimage)

## เครดิต

- คำแปลต้นทาง: [korewaChino/balatro-thai](https://github.com/korewaChino/balatro-thai) โดย Cappy Ishihara, Aikoyori Hoshiane และผู้ช่วยพิสูจน์อักษร (MIT)
- มอดไทยต้นฉบับ: ไม่เมาไม่แปล (maimaomaiplae)
- ฟอนต์: ดัดแปลงจาก Sarabun โดย Cadson Demak (SIL OFL 1.1)
- ตัวโหลดมอด: Lovely Injector โดย ethangreen-dev

โค้ดและคำแปลใช้สัญญาอนุญาต MIT (`LICENSE`) ฟอนต์ใช้ OFL (`LICENSE-Sarabun-OFL.txt`)

โปรเจกต์นี้แฟนเกมทำ ไม่เกี่ยวข้องกับ LocalThunk หรือ Playstack และไม่มีไฟล์ของเกมรวมอยู่ ต้องมีเกมของแท้
