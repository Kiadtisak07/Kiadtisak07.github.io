# Personal Portfolio Website — การบ้าน HW 8 + HW 9 (HTML + CSS + ASP.NET + Guestbook)

เว็บไซต์ Portfolio ส่วนตัวของ **เกียรติศักดิ์ ปรีชานนท์ (นิว)** — รหัสนักศึกษา 6810301018
นักศึกษาสาขาวิศวกรรมคอมพิวเตอร์ คณะเทคโนโลยีดิจิทัล สถาบันเทคโนโลยีจิตรลดา (CDTI)

- **Local (IIS):** http://localhost:8080 (รองรับ ASP.NET — ต้องรันบน IIS เพื่อใช้หน้า .aspx)
- **Cloud (GitHub Pages):** https://kiadtisak07.github.io (Static Hosting — แสดงเฉพาะหน้า HTML)

## โครงสร้างหน้าเว็บ

| ไฟล์ | หน้า |
|--|--|
| `index.html` | หน้าแรก — แนะนำตัว + เอฟเฟกต์พิมพ์ข้อความ |
| `about.html` | เกี่ยวกับฉัน |
| `roadmap.html` | เส้นทางของฉัน (การศึกษา ม.ต้น → ปริญญาตรี) |
| `skills.html` | ทักษะ — แถบเลื่อนไอคอน |
| `projects.html` | โปรเจกต์ — การ์ดผลงาน 4 ชิ้น |
| `homework.html` | ผลงานการบ้าน — การ์ดชุดที่ 2-7 + เพิ่มการ์ดใหม่ได้ (localStorage) |
| `cv.aspx` | ประวัติย่อ (CV / Resume) — ASP.NET แสดงวันที่จากเซิร์ฟเวอร์ + ปุ่มพิมพ์ |
| `contact.aspx` | ติดต่อฉัน — ฟอร์มส่งแบบ POST ประมวลผลด้วย ASP.NET |
| `guestbook.aspx` | สมุดเยี่ยม — รับ/แสดงข้อความด้วย C# (HW 9) |

## เทคโนโลยี

- HTML5 + CSS3 (Flexbox / Grid, Responsive ทุกขนาดจอ, ผ่าน W3C Validator)
- JavaScript ล้วน ไม่พึ่งไลบรารีหลัก (typing effect, scroll reveal, การ์ดการบ้านแบบ dynamic, ตรวจสอบฟอร์ม)
- ASP.NET (C# inline) — Server-side ด้วย `<%= %>`, Request.Form, static List สำหรับ Guestbook
- Deploy: IIS (พอร์ต 8080, รองรับ .aspx) และ GitHub Pages (static)

## ติดต่อ

- **Email:** [kiadtisakpreechanon05@gmail.com](mailto:kiadtisakpreechanon05@gmail.com)
- **GitHub:** [Kiadtisak07](https://github.com/Kiadtisak07)
