# CP353004/SC313004 Software Engineering — Lab#5: Test Automation

โฟลเดอร์นี้เก็บไฟล์ทั้งหมดสำหรับ **Lab 5: Test Automation (Event Registration)**

## โครงสร้างไฟล์ในโฟลเดอร์ `lab5`

```text
lab5/
├── Lab5_TestAutomation_Report.docx   # แบบฟอร์มรายงาน UAT (ต้นฉบับ)
├── Starterfiles_Lab5.zip             # ไฟล์ Zip ต้นฉบับจากอาจารย์
├── Starterfiles/
│   └── Lab5/
│       ├── Registration.html         # หน้าฟอร์มลงทะเบียนเข้าร่วมกิจกรรม
│       └── Success.html              # หน้าลงทะเบียนสำเร็จ
└── README.md                         # คู่มือและสรุปโจทย์ Lab 5
```

---

## วิธีเปิดเว็บจำลอง (Local Web Server)

รันคำสั่งต่อไปนี้จากโฟลเดอร์ `Starterfiles` เพื่อให้เปิด URL ตามโจทย์ (`http://localhost:7272/Lab5/Registration.html`) ได้ตรงตามแบบฟอร์มทดสอบ:

```powershell
cd "E:\software en lab\lab5\Starterfiles"
py -m http.server 7272
```

จากนั้นเปิดเบราว์เซอร์ไปที่: `http://localhost:7272/Lab5/Registration.html`

---

## สรุป Test Scenarios & Test Cases (รวม 8 เคส)

### Scenario 1: `UAT-Lab5-001` — ลงทะเบียนเข้าร่วมกิจกรรมสำเร็จ (2 เคส)

| No. | Test Case | Input Data | Expected Result |
| --- | --- | --- | --- |
| 1 | **Register Success** | First Name=`Somsri`, Last Name=`Sodsai`, Organization=`CS KKU`, Email=`somsri@kkumail.com`, Phone=`081-001-1234` | เปิดหน้า `Success.html`, Title = `Success`, แสดง `Success` และ `Thank you for participating in our event` |
| 2 | **Register Success No Organization Info** | First Name=`Somsri`, Last Name=`Sodsai`, Organization=(ว่าง), Email=`somsri@kkumail.com`, Phone=`081-001-1234` | เปิดหน้า `Success.html`, Title = `Success`, แสดง `Success` และ `Thank you for participating in our event` |

### Scenario 2: `UAT-Lab5-002` — ลงทะเบียนเข้าร่วมกิจกรรมไม่สำเร็จ (6 เคส)

| No. | Test Case | Input Data ที่เว้นว่าง/ผิด | Expected Result (อยู่ที่หน้า Event Registration เดิม) |
| --- | --- | --- | --- |
| 1 | **Empty First Name** | เว้น First Name | แสดงข้อความ `Please enter your first name!!` |
| 2 | **Empty Last Name** | เว้น Last Name | แสดงข้อความ `Please enter your last name!!` |
| 3 | **Empty First Name and Last Name** | เว้น First Name และ Last Name | แสดงข้อความ `Please enter your name!!` |
| 4 | **Empty Email** | เว้น Email | แสดงข้อความ `Please enter your email!!` |
| 5 | **Empty Phone Number** | เว้น Phone No. | แสดงข้อความ `Please enter your phone number!!` |
| 6 | **Invalid Phone Number** | Phone No. = `1234` | แสดงข้อความ `Please enter a valid phone number, e.g., 081-234-5678, 081 234 5678, or 081.234.5678)` |

---

## ข้อสังเกต (Defect ที่พบในโค้ด `Registration.html`)

- **เคส Invalid Phone Number (`UAT-Lab5-002`):**
  - **Expected:** `Please enter a valid phone number, e.g., 081-234-5678, 081 234 5678, or 081.234.5678)`
  - **Actual ในโค้ด (`Registration.html` บรรทัด 57):** `Please enter a valid phone number!!`
  - **ผลลัพธ์:** เคสนี้จะ **Fail** เพื่อให้บันทึกเป็น **Defect** ในรายงาน UAT
