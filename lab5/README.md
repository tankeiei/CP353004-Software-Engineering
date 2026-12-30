# CP353004/SC313004 Software Engineering — Lab#5: Test Automation

**ผู้จัดทำ:** แทนคุณ พันธ์นิกุล (`673380301-0`)  
**อีเมล:** tankun.p@kkumail.com

## โครงสร้างไฟล์ในโฟลเดอร์ `lab5`

```text
lab5/
├── Lab5_TestAutomation_Report 673380301-0.docx   # รายงานผลการทดสอบ UAT (Word)
├── Lab5_TestAutomation_Report 673380301-0.pdf    # รายงานผลการทดสอบ UAT (PDF)
├── Starterfiles_Lab5.zip                         # ไฟล์ Zip ต้นฉบับ
├── Starterfiles/
│   └── Lab5/
│       ├── Registration.html                     # หน้าฟอร์มลงทะเบียนเข้าร่วมกิจกรรม
│       └── Success.html                          # หน้าลงทะเบียนสำเร็จ
├── tests/
│   ├── resource.robot                            # ตัวแปรและ Keyword กลาง (SeleniumLibrary)
│   ├── UAT-Lab5-001.robot                        # Scenario 1: ลงทะเบียนสำเร็จ (2 เคส)
│   └── UAT-Lab5-002.robot                        # Scenario 2: ลงทะเบียนไม่สำเร็จ (6 เคส)
├── results/
│   ├── report.html                               # สรุปผลการรัน Robot Framework
│   ├── log.html                                  # รายละเอียดผลการรันทุกขั้นตอน
│   ├── output.xml                                # ไฟล์ผลลัพธ์ XML
│   └── selenium-screenshot-1.png                 # ภาพหลักฐาน Defect (DEF-001)
└── README.md
```

---

## วิธีติดตั้งและรัน Automated Test

### 1. เตรียม Virtual Environment และติดตั้งแพ็กเกจ
```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install robotframework robotframework-seleniumlibrary
```

### 2. เปิด Local Web Server พอร์ต `7272` (Terminal 1)
```powershell
cd Starterfiles
py -m http.server 7272
```
URL ทดสอบ: `http://localhost:7272/Lab5/Registration.html`

### 3. รัน Automated Test ด้วย Robot Framework (Terminal 2)
```powershell
robot -d results tests/
```

---

## สรุปผลการทดสอบ (8 Test Cases: 7 Pass, 1 Fail)

| Scenario ID | Scenario Name | Test Case# | Pass | Fail | Defect ID |
| --- | --- | :---: | :---: | :---: | :---: |
| `UAT-Lab5-001` | ลงทะเบียนเข้าร่วมกิจกรรมสำเร็จ | 2 | 2 | 0 | - |
| `UAT-Lab5-002` | ลงทะเบียนเข้าร่วมกิจกรรมไม่สำเร็จ | 6 | 5 | 1 | `DEF-001` |
| **รวม** | | **8** | **7** | **1** | **`DEF-001`** |

### รายละเอียด Defect (`DEF-001`)
- **Test Case:** `Invalid Phone Number` (`UAT-Lab5-002`, กรอกเบอร์โทร `1234`)
- **Expected Result:** `Please enter a valid phone number, e.g., 081-234-5678, 081 234 5678, or 081.234.5678)`
- **Actual Result:** `Please enter a valid phone number!!` (`Registration.html` บรรทัด 57)
