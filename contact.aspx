<%@ Page Language="C#" %>
<script runat="server">
    /* ======================================================
       หน้าติดต่อ — รับข้อมูลจากฟอร์มด้วย ASP.NET (ฝั่งเซิร์ฟเวอร์)
       เมื่อผู้ใช้กดส่ง ระบบจะประมวลผลและตอบกลับด้วย C#
       ====================================================== */
    bool submitted = false;
    string cName = "", cEmail = "", cSubject = "", cMessage = "";

    string ThaiDate(DateTime dt)
    {
        string[] m = { "ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค." };
        return string.Format("{0} {1} {2} เวลา {3:HH:mm:ss} น.", dt.Day, m[dt.Month - 1], dt.Year + 543, dt);
    }

    void Page_Load(object sender, EventArgs e)
    {
        if (Request.HttpMethod == "POST")
        {
            cName = (Request.Form["fullName"] ?? "").Trim();
            cEmail = (Request.Form["emailAddress"] ?? "").Trim();
            cSubject = (Request.Form["emailSubject"] ?? "").Trim();
            cMessage = (Request.Form["messageContent"] ?? "").Trim();

            // ตรวจสอบซ้ำฝั่งเซิร์ฟเวอร์
            if (cName.Length > 0 && cEmail.Length > 0 && cMessage.Length > 0)
            {
                submitted = true;
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="th" class="no-js">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="ติดต่อ เกียรติศักดิ์ ปรีชานนท์ ผ่านแบบฟอร์มส่งข้อความ (ประมวลผลด้วย ASP.NET) อีเมล GitHub หรือ Instagram">
    <title>ติดต่อฉัน | Portfolio เกียรติศักดิ์ ปรีชานนท์</title>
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
            <a href="cv.aspx">CV</a>
            <a href="contact.aspx" class="active">ติดต่อฉัน</a>
            <a href="guestbook.aspx">สมุดเยี่ยม</a>
        </nav>
    </header>

    <main>
        <!-- ส่วนติดต่อฉัน -->
        <section class="contact">
            <h2 class="heading">ติดต่อ<span>ฉัน!</span></h2>
            <p class="section-intro">
                มีคำถาม ข้อเสนอแนะ หรืออยากชวนทำโปรเจกต์ กรอกแบบฟอร์มด้านล่างได้เลย
                เมื่อกดส่ง ระบบเซิร์ฟเวอร์ (ASP.NET) จะรับข้อมูลและตอบกลับยืนยันให้ทันที
            </p>

            <% if (submitted) { %>
                <!-- ผลลัพธ์ที่เซิร์ฟเวอร์ตอบกลับหลังรับฟอร์ม -->
                <div class="form-result" data-reveal>
                    <h3>
                        <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M9 16.2 4.8 12l-1.4 1.4L9 19 21 7l-1.4-1.4z"/></svg>
                        ได้รับข้อความของคุณแล้ว
                    </h3>
                    <p>เรียนคุณ <strong><%= Server.HtmlEncode(cName) %></strong> ระบบได้รับข้อความของคุณเรียบร้อยแล้ว</p>
                    <ul>
                        <li><strong>อีเมลของคุณ:</strong> <%= Server.HtmlEncode(cEmail) %></li>
                        <li><strong>หัวข้อ:</strong> <%= Server.HtmlEncode(string.IsNullOrEmpty(cSubject) ? "(ไม่ได้ระบุ)" : cSubject) %></li>
                        <li><strong>ข้อความ:</strong> <%= Server.HtmlEncode(cMessage) %></li>
                        <li><strong>รับเมื่อ:</strong> <%= ThaiDate(DateTime.Now) %></li>
                        <li><strong>ส่งจากหมายเลข IP:</strong> <%= Request.UserHostAddress %></li>
                    </ul>
                    <a href="contact.aspx" class="btn btn-outline">ส่งข้อความใหม่</a>
                </div>
            <% } else { %>
                <form method="post" action="contact.aspx" id="contactForm" onsubmit="return validateContact()" data-reveal>
                    <div class="input-box">
                        <div class="input-field">
                            <input type="text" name="fullName" id="fullName" placeholder="ชื่อ-นามสกุล" required>
                            <span class="focus"></span>
                        </div>
                        <div class="input-field">
                            <input type="email" name="emailAddress" id="emailAddress" placeholder="อีเมลของคุณ" required>
                            <span class="focus"></span>
                        </div>
                    </div>

                    <div class="input-box">
                        <div class="input-field">
                            <input type="tel" name="mobileNumber" id="mobileNumber" placeholder="เบอร์โทรศัพท์">
                            <span class="focus"></span>
                        </div>
                        <div class="input-field">
                            <input type="text" name="emailSubject" id="emailSubject" placeholder="หัวข้อเรื่อง">
                            <span class="focus"></span>
                        </div>
                    </div>

                    <div class="textarea-field">
                        <textarea name="messageContent" id="messageContent" cols="30" rows="10" placeholder="ข้อความของคุณ" required></textarea>
                        <span class="focus"></span>
                    </div>

                    <div class="gb-error" id="contact_error" role="alert"></div>

                    <div class="btn-box">
                        <button type="submit" class="btn">ส่งข้อความ</button>
                    </div>
                </form>
            <% } %>

            <div class="contact-channels" data-reveal>
                <h3>ช่องทาง<span>อื่น ๆ</span></h3>
                <ul>
                    <li>
                        <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M3 5h18a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H3a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1zm9 7.4L20.2 7H3.8L12 12.4zM4 9.6V17h16V9.6l-8 5.2-8-5.2z"/></svg>
                        อีเมล: <a href="mailto:kiadtisakpreechanon05@gmail.com">kiadtisakpreechanon05@gmail.com</a>
                    </li>
                    <li>
                        <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C4.422 18.07 3.633 17.7 3.633 17.7c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"/></svg>
                        GitHub: <a href="https://github.com/Kiadtisak07">github.com/Kiadtisak07</a>
                    </li>
                    <li>
                        <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M7.5 2h9A5.5 5.5 0 0 1 22 7.5v9a5.5 5.5 0 0 1-5.5 5.5h-9A5.5 5.5 0 0 1 2 16.5v-9A5.5 5.5 0 0 1 7.5 2zm0 2A3.5 3.5 0 0 0 4 7.5v9A3.5 3.5 0 0 0 7.5 20h9a3.5 3.5 0 0 0 3.5-3.5v-9A3.5 3.5 0 0 0 16.5 4h-9zM12 7a5 5 0 1 1 0 10 5 5 0 0 1 0-10zm0 2a3 3 0 1 0 0 6 3 3 0 0 0 0-6zm5.3-3.1a1.2 1.2 0 1 1 0 2.4 1.2 1.2 0 0 1 0-2.4z"/></svg>
                        Instagram: <a href="https://www.instagram.com/kiadtisakpreechanon/profilecard/?igsh=OTNkcjNybmZxYzkx">@kiadtisakpreechanon</a>
                    </li>
                </ul>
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

    <!-- JavaScript ตรวจสอบฟอร์มก่อนส่ง (Client-side Validation) -->
    <script>
        function validateContact() {
            var name = document.getElementById('fullName').value.trim();
            var email = document.getElementById('emailAddress').value.trim();
            var message = document.getElementById('messageContent').value.trim();
            var error = document.getElementById('contact_error');
            error.textContent = '';

            if (name === '') {
                error.textContent = 'กรุณากรอกชื่อ-นามสกุล';
                alert('กรุณากรอกชื่อ-นามสกุล');
                return false;
            }
            // ตรวจรูปแบบอีเมลอย่างง่าย
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                error.textContent = 'กรุณากรอกอีเมลให้ถูกต้อง เช่น name@example.com';
                alert('รูปแบบอีเมลไม่ถูกต้อง');
                return false;
            }
            if (message === '') {
                error.textContent = 'กรุณากรอกข้อความ';
                alert('กรุณากรอกข้อความ');
                return false;
            }
            return true;
        }
    </script>
    <script src="script.js"></script>
</body>
</html>
