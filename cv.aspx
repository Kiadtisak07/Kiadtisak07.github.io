<%@ Page Language="C#" %>
<script runat="server">
    /* หน้า CV — ใช้ ASP.NET แสดงวันที่ปัจจุบันจากเซิร์ฟเวอร์ (ข้อมูล ณ วันที่ล่าสุด) */
    string ThaiDate(DateTime dt)
    {
        string[] m = { "ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค." };
        return string.Format("{0} {1} {2}", dt.Day, m[dt.Month - 1], dt.Year + 543);
    }
</script>
<!DOCTYPE html>
<html lang="th" class="no-js">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="ประวัติย่อ (CV / Resume) ของ เกียรติศักดิ์ ปรีชานนท์ การศึกษา ทักษะ ประสบการณ์ และช่องทางติดต่อ">
    <title>CV / Resume | Portfolio เกียรติศักดิ์ ปรีชานนท์</title>
    <link rel="icon" href="data:image/svg+xml,%3Csvg%20xmlns='http://www.w3.org/2000/svg'%20viewBox='0%200%20100%20100'%3E%3Ctext%20y='.9em'%20font-size='90'%3E%F0%9F%92%BB%3C/text%3E%3C/svg%3E">
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <!-- ส่วนหัวและเมนูนำทาง -->
    <header class="header">
        <a href="index.html" class="logo">New<span>.</span>Portfolio</a>

        <button type="button" class="menu-btn" id="menu-icon" aria-label="เปิดหรือปิดเมนู" aria-expanded="false">
            <svg class="icon icon-menu" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 6h18v2H3zm0 5h18v2H3zm0 5h18v2H3z"/></svg>
            <svg class="icon icon-close" viewBox="0 0 24 24" aria-hidden="true"><path d="M5.7 4.3 12 10.6l6.3-6.3 1.4 1.4L13.4 12l6.3 6.3-1.4 1.4L12 13.4l-6.3 6.3-1.4-1.4L10.6 12 4.3 5.7 5.7 4.3z"/></svg>
        </button>

        <nav class="navbar" id="navbar">
            <a href="index.html">หน้าแรก</a>
            <a href="about.html">เกี่ยวกับฉัน</a>
            <a href="roadmap.html">เส้นทางของฉัน</a>
            <a href="skills.html">ทักษะ</a>
            <a href="projects.html">โปรเจกต์</a>
            <a href="homework.html">ผลงานการบ้าน</a>
            <a href="cv.aspx" class="active">CV</a>
            <a href="contact.aspx">ติดต่อฉัน</a>
            <a href="guestbook.aspx">สมุดเยี่ยม</a>
        </nav>
    </header>

    <main>
        <!-- ส่วนประวัติย่อ (CV / Resume) -->
        <section class="cv">
            <h2 class="heading">ประวัติย่อ <span>(CV)</span></h2>

            <div class="cv-container">
                <!-- คอลัมน์ซ้าย: ข้อมูลส่วนตัวและช่องทางติดต่อ -->
                <aside class="cv-side" data-reveal>
                    <img src="images/my_student_photo.jpg" class="cv-photo" alt="รูปถ่ายนักศึกษาของเกียรติศักดิ์ ปรีชานนท์">
                    <h3>นายเกียรติศักดิ์ ปรีชานนท์</h3>
                    <p class="cv-sub">Kiadtisak Preechanon (นิว)</p>
                    <p class="cv-sub">นักศึกษาวิศวกรรมคอมพิวเตอร์ ชั้นปีที่ 2</p>
                    <p class="cv-sub">รหัสนักศึกษา 6810301018</p>

                    <button type="button" class="btn" onclick="printCV()">พิมพ์ CV นี้</button>

                    <h4>ช่องทางติดต่อ</h4>
                    <ul class="cv-contact">
                        <li>
                            <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 5h18a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1zm9 7.4L20.2 7H3.8L12 12.4zM4 9.6V17h16V9.6l-8 5.2-8-5.2z"/></svg>
                            <a href="mailto:kiadtisakpreechanon05@gmail.com">kiadtisakpreechanon05@gmail.com</a>
                        </li>
                        <li>
                            <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C4.422 18.07 3.633 17.7 3.633 17.7c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/></svg>
                            <a href="https://github.com/Kiadtisak07">github.com/Kiadtisak07</a>
                        </li>
                        <li>
                            <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M7.5 2h9A5.5 5.5 0 0 1 22 7.5v9a5.5 5.5 0 0 1-5.5 5.5h-9A5.5 5.5 0 0 1 2 16.5v-9A5.5 5.5 0 0 1 7.5 2zm0 2A3.5 3.5 0 0 0 4 7.5v9A3.5 3.5 0 0 0 7.5 20h9a3.5 3.5 0 0 0 3.5-3.5v-9A3.5 3.5 0 0 0 16.5 4h-9zM12 7a5 5 0 1 1 0 10 5 5 0 0 1 0-10zm0 2a3 3 0 1 0 0 6 3 3 0 0 0 0-6zm5.3-3.1a1.2 1.2 0 1 1 0 2.4 1.2 1.2 0 0 1 0-2.4z"/></svg>
                            <a href="https://www.instagram.com/kiadtisakpreechanon/profilecard/?igsh=OTNkcjNybmZxYzkx">@kiadtisakpreechanon</a>
                        </li>
                        <li>
                            <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2a7 7 0 0 1 7 7c0 5.2-7 13-7 13S5 14.2 5 9a7 7 0 0 1 7-7zm0 9.5A2.5 2.5 0 1 0 12 6.5a2.5 2.5 0 0 0 0 5z"/></svg>
                            สถาบันเทคโนโลยีจิตรลดา กรุงเทพมหานคร
                        </li>
                    </ul>
                </aside>

                <!-- คอลัมน์ขวา: การศึกษา ทักษะ ประสบการณ์ -->
                <div class="cv-main">
                    <section class="cv-block" data-reveal>
                        <h4>การศึกษา</h4>
                        <ul>
                            <li>
                                <span class="cv-year">พ.ศ. 2568 - 2572 (กำลังศึกษา)</span>
                                <strong>ปริญญาตรี - สถาบันเทคโนโลยีจิตรลดา</strong>
                                คณะเทคโนโลยีดิจิทัล สาขาวิศวกรรมคอมพิวเตอร์
                            </li>
                            <li>
                                <span class="cv-year">พ.ศ. 2565 - 2567</span>
                                <strong>มัธยมศึกษาตอนปลาย - โรงเรียนไตรมิตรวิทยาลัย</strong>
                                เกรดเฉลี่ย 3.94
                            </li>
                            <li>
                                <span class="cv-year">พ.ศ. 2562 - 2565</span>
                                <strong>มัธยมศึกษาตอนต้น - โรงเรียนธนบุรีวรเทพีพลารักษ์</strong>
                                เกรดเฉลี่ย 3.94
                            </li>
                        </ul>
                    </section>

                    <section class="cv-block" data-reveal>
                        <h4>ทักษะ (Skills)</h4>
                        <span class="tag">HTML5</span>
                        <span class="tag">CSS3</span>
                        <span class="tag">JavaScript</span>
                        <span class="tag">Python</span>
                        <span class="tag">C#</span>
                        <span class="tag">ASP.NET</span>
                        <span class="tag">IIS Web Server</span>
                        <span class="tag">Git &amp; GitHub</span>
                        <span class="tag">Figma</span>
                        <span class="tag">Canva</span>
                        <span class="tag">Microsoft Excel</span>
                    </section>

                    <section class="cv-block" data-reveal>
                        <h4>ประสบการณ์และกิจกรรม</h4>
                        <ul>
                            <li>
                                <strong>รองประธานคณะกรรมการนักเรียน</strong>
                                โรงเรียนไตรมิตรวิทยาลัย - ประสานงานกิจกรรมของโรงเรียนและเป็นตัวแทนเสียงของนักเรียน
                            </li>
                            <li>
                                <strong>ประธานคณะกรรมการแกนนำอนุรักษ์สิ่งแวดล้อม</strong>
                                โรงเรียนไตรมิตรวิทยาลัย - นำทีมจัดกิจกรรมรณรงค์ด้านสิ่งแวดล้อมภายในโรงเรียน
                            </li>
                            <li>
                                <strong>ผลงานโปรเจกต์ด้านเทคโนโลยี</strong>
                                เว็บไซต์ Trend Tech, ออกแบบแอป ADMON (Figma), โมเดล AI คัดแยกขยะอิเล็กทรอนิกส์
                                และแดชบอร์ดติดตามการปลูกต้นอ่อนทานตะวัน
                            </li>
                            <li>
                                <strong>ผลงานรายวิชา Backend Developer</strong>
                                พัฒนาโปรแกรม Windows Forms, การประมวลผลไฟล์ CSV, เอกสาร URS, แผนภาพ UML,
                                ติดตั้งเว็บไซต์บน IIS Web Server และพัฒนาเว็บ Dynamic ด้วย ASP.NET
                            </li>
                        </ul>
                    </section>

                    <!-- ข้อมูลจากเซิร์ฟเวอร์ (ASP.NET) -->
                    <p class="cv-updated">ข้อมูล CV ปรับปรุงล่าสุด ณ วันที่ <%= ThaiDate(DateTime.Now) %> (แสดงโดยเซิร์ฟเวอร์ ASP.NET)</p>
                </div>
            </div>
        </section>
    </main>

    <!-- ส่วนท้ายเว็บไซต์ -->
    <footer class="footer">
        <div class="footer-text">
            <p>Copyright &copy; พ.ศ. <%= DateTime.Now.Year + 543 %> เกียรติศักดิ์ ปรีชานนท์ | สงวนลิขสิทธิ์ทุกประการ</p>
        </div>
        <div class="footer-iconTop">
            <a href="#" aria-label="กลับขึ้นด้านบนสุดของหน้า">
                <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="m12 5 8 8-1.4 1.4L13 8.8V20h-2V8.8l-5.6 5.6L4 13l8-8z"/></svg>
            </a>
        </div>
    </footer>

    <!-- JavaScript: สั่งพิมพ์หน้า CV -->
    <script>
        function printCV() {
            window.print();
        }
    </script>
    <script src="script.js"></script>
</body>
</html>
