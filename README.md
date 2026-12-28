# Balatro ภาษาไทยสำหรับ Mac

มอดภาษาไทยสำหรับ Balatro เวอร์ชัน Steam บน Mac พร้อมเว็บช่วยหาคู่คอมโบโจ๊กเกอร์

- **ดาวน์โหลดมอด:** [Balatro-Thai-Mac.zip](https://github.com/Lock-Lee/balatro-thai-mac/raw/main/docs/Balatro-Thai-Mac.zip) ([ดูรุ่นทั้งหมด](https://github.com/Lock-Lee/balatro-thai-mac/releases))
- **เว็บหาคู่คอมโบ:** https://lock-lee.github.io/balatro-thai-mac/

## มอดภาษาไทย

- คำอธิบายการ์ดภาษาไทยที่เขียนใหม่ให้อ่านเข้าใจง่าย
- ฟอนต์มีหัว ช่องไฟกว้าง สระและวรรณยุกต์ไม่ชนกัน
- ชื่อโจ๊กเกอร์ ไพ่ทาโรต์ และบอสเป็นภาษาอังกฤษ เพื่อให้ค้นหาไกด์ได้
- เพิ่มภาษาไทยเป็นอีกหนึ่งภาษา ภาษาอื่นในเกมยังใช้ได้ตามเดิม

### ติดตั้ง

1. ปิดเกม แล้วโหลด `Balatro-Thai-Mac.zip` จาก[ลิงก์นี้](https://github.com/Lock-Lee/balatro-thai-mac/raw/main/docs/Balatro-Thai-Mac.zip) มาแตกไฟล์
2. เปิด Terminal พิมพ์ `bash` เว้นวรรค ลาก `install.sh` มาวาง แล้วกด Return
3. เปิด Steam ค้างไว้ แล้วดับเบิลคลิก **Balatro Thai** บนเดสก์ท็อป
4. ในเกมกดปุ่มภาษามุมขวาล่าง แล้วเลือก **ไทย**

ตัวติดตั้งจะสำรองเซฟไว้ใน Documents และดาวน์โหลด [Lovely Injector](https://github.com/ethangreen-dev/lovely-injector) v0.10.0 จาก GitHub โดยตรวจ checksum ก่อนใช้

ต้องเปิดเกมจาก **Balatro Thai** เท่านั้นถึงจะมีภาษาไทย ถ้ากด Play ใน Steam จะได้เกมปกติ ถอนมอดได้ด้วย `uninstall.sh` (ไม่แตะเซฟ)

## เว็บหาคู่คอมโบ

เลือกโจ๊กเกอร์ 1 ใบจาก 150 ใบ แล้วดูว่าเข้ากับใบไหน เพราะอะไร ควรลงมือแบบไหน และทีม 5 ใบที่ควรจัด มีเครื่องคำนวณแต้มในหน้าเดียวกัน

หน้าเว็บไม่มีรูปจากเกม ถ้าอยากเห็นรูปการ์ดจริง ให้เลือกไฟล์ `Balatro.love` จากเกมที่คุณซื้อเอง เว็บอ่านรูปมาแสดงชั่วคราวในเบราว์เซอร์ของคุณ ไม่อัปโหลดและไม่เก็บไฟล์ไว้ ต้องเลือกใหม่ทุกครั้งที่เปิด

## ช่วยแก้คำแปล

แก้ที่ `src/th_TH.lua` แล้วรัน `python3 tools/build.py` สคริปต์จะจัดตำแหน่งสระและวรรณยุกต์ให้ฟอนต์ของมอด

## เครดิต

- คำแปลต้นทาง: [korewaChino/balatro-thai](https://github.com/korewaChino/balatro-thai) โดย Cappy Ishihara, Aikoyori Hoshiane และผู้ช่วยพิสูจน์อักษร (MIT)
- มอดไทยต้นฉบับ: ไม่เมาไม่แปล (maimaomaiplae)
- ฟอนต์: ดัดแปลงจาก Sarabun โดย Cadson Demak (SIL OFL 1.1)
- ตัวโหลดมอด: Lovely Injector โดย ethangreen-dev

โค้ดและคำแปลใช้สัญญาอนุญาต MIT (`LICENSE`) ฟอนต์ใช้ OFL (`LICENSE-Sarabun-OFL.txt`)

โปรเจกต์นี้แฟนเกมทำ ไม่เกี่ยวข้องกับ LocalThunk หรือ Playstack และไม่มีไฟล์ของเกมรวมอยู่ ต้องมีเกมของแท้
