<%@ Page Language="C#" %>
<%@ Import Namespace="System.Collections.Generic" %>
<script runat="server">
    /* ======================================================
       Guestbook (สมุดเยี่ยมชม) — ประมวลผลฝั่งเซิร์ฟเวอร์ด้วย C#
       เก็บข้อความไว้ในหน่วยความจำด้วย List (static) ตามโจทย์
       ไม่ต้องใช้ฐานข้อมูล
       ====================================================== */

    // โครงสร้างข้อความ 1 รายการในสมุดเยี่ยม
    public class GuestMessage
    {
        public string Name;
        public string Text;
        public DateTime Time;
        public string Ip;
    }

    // รายการข้อความทั้งหมด (static = คงอยู่ตลอดอายุแอปพลิเคชัน)
    static List<GuestMessage> messages = new List<GuestMessage>()
    {
        new GuestMessage { Name = "อาจารย์ผู้สอน", Text = "เว็บไซต์ออกแบบสวยงามและใช้งานง่ายมากครับ", Time = DateTime.Now.AddHours(-6), Ip = "127.0.0.1" },
        new GuestMessage { Name = "เพื่อนร่วมชั้น", Text = "หน้า Guestbook ทำได้ดีมาก ขอชื่นชมผลงานครับ", Time = DateTime.Now.AddHours(-3), Ip = "127.0.0.1" },
        new GuestMessage { Name = "รุ่นพี่ CDTI", Text = "เก่งมากน้องนิว พัฒนา ASP.NET ได้ดีเลย สู้ ๆ นะ", Time = DateTime.Now.AddMinutes(-40), Ip = "127.0.0.1" }
    };

    // แปลงวันที่เป็นรูปแบบไทย (พ.ศ.)
    string ThaiDate(DateTime dt)
    {
        string[] m = { "ม.ค.", "ก.พ.", "มี.ค.", "เม.ย.", "พ.ค.", "มิ.ย.", "ก.ค.", "ส.ค.", "ก.ย.", "ต.ค.", "พ.ย.", "ธ.ค." };
        return string.Format("{0} {1} {2} เวลา {3:HH:mm} น.", dt.Day, m[dt.Month - 1], dt.Year + 543, dt);
    }

    // เมื่อผู้ใช้กดส่งฟอร์ม (HTTP POST) ให้บันทึกข้อความใหม่
    void Page_Load(object sender, EventArgs e)
    {
        if (Request.HttpMethod == "POST")
        {
            string name = (Request.Form["gb_name"] ?? "").Trim();
            string text = (Request.Form["gb_message"] ?? "").Trim();

            // ตรวจสอบข้อมูลอีกครั้งฝั่งเซิร์ฟเวอร์ (กันกรณีปิด JavaScript)
            if (name.Length > 0 && text.Length > 0)
            {
                messages.Insert(0, new GuestMessage
                {
                    Name = name,
                    Text = text,
                    Time = DateTime.Now,
                    Ip = Request.UserHostAddress
                });
                // ใช้รูปแบบ Post/Redirect/Get กันการส่งซ้ำเมื่อรีเฟรช
                Response.Redirect("guestbook.aspx?sent=1");
            }
        }
    }
</script>
<!DOCTYPE html>
<html lang="th" class="no-js">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="สมุดเยี่ยมชม (Guestbook) เว็บไซต์ของ เกียรติศักดิ์ ปรีชานนท์ ฝากข้อความถึงเจ้าของเว็บได้ที่นี่">
    <title>สมุดเยี่ยม | Portfolio เกียรติศักดิ์ ปรีชานนท์</title>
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
            <a href="contact.aspx">ติดต่อฉัน</a>
            <a href="guestbook.aspx" class="active">สมุดเยี่ยม</a>
        </nav>
    </header>

    <main>
        <!-- ส่วนสมุดเยี่ยมชม (Guestbook) -->
        <section class="guestbook">
            <h2 class="heading">สมุด<span>เยี่ยมชม</span></h2>
            <p class="section-intro">
                ยินดีต้อนรับสู่สมุดเยี่ยมชม! หากคุณชอบผลงานของผม หรือมีคำแนะนำดี ๆ
                ฝากข้อความถึงผมได้เลยครับ ข้อความของทุกคนจะแสดงอยู่ด้านล่างของหน้านี้
            </p>

            <div class="gb-wrap">
                <!-- แบบฟอร์มฝากข้อความ (ส่งแบบ POST ไปประมวลผลที่ guestbook.aspx) -->
                <div class="gb-form-box" data-reveal>
                    <h3>ฝากข้อความถึงเจ้าของเว็บ</h3>

                    <% if (Request.QueryString["sent"] == "1") { %>
                        <div class="gb-success" role="status">
                            <svg class="icon" viewBox="0 0 24 24" aria-hidden="true"><path d="M9 16.2 4.8 12l-1.4 1.4L9 19 21 7l-1.4-1.4z"/></svg>
                            ส่งข้อความเรียบร้อยแล้ว ขอบคุณสำหรับข้อความของคุณครับ
                        </div>
                    <% } %>

                    <form method="post" action="guestbook.aspx" id="gbForm" onsubmit="return validateGuestbook()">
                        <div class="gb-field">
                            <label for="gb_name">ชื่อของคุณ</label>
                            <input type="text" name="gb_name" id="gb_name" maxlength="50" placeholder="เช่น สมชาย ใจดี">
                        </div>
                        <div class="gb-field">
                            <label for="gb_message">ข้อความ</label>
                            <textarea name="gb_message" id="gb_message" rows="4" maxlength="300"
                                placeholder="เขียนข้อความถึงเจ้าของเว็บ..." oninput="updateCount()"></textarea>
                            <small class="gb-counter" id="gb_counter">0 / 300 ตัวอักษร</small>
                        </div>
                        <div class="gb-error" id="gb_error" role="alert"></div>
                        <button type="submit" class="btn">ส่งข้อความ</button>
                    </form>
                </div>

                <!-- รายการข้อความทั้งหมด (สร้างจากฝั่งเซิร์ฟเวอร์) -->
                <div class="gb-list-box" data-reveal>
                    <h3>ข้อความทั้งหมด <span class="gb-count"><%= messages.Count %></span> ข้อความ</h3>

                    <% foreach (var msg in messages) { %>
                        <article class="gb-entry">
                            <div class="gb-entry-top">
                                <span class="gb-avatar"><%= Server.HtmlEncode(msg.Name.Substring(0, 1)) %></span>
                                <div class="gb-entry-meta">
                                    <span class="gb-entry-name"><%= Server.HtmlEncode(msg.Name) %></span>
                                    <span class="gb-entry-time"><%= ThaiDate(msg.Time) %></span>
                                </div>
                            </div>
                            <p class="gb-entry-message"><%= Server.HtmlEncode(msg.Text) %></p>
                            <span class="gb-entry-ip">ส่งจากหมายเลข IP: <%= msg.Ip %></span>
                        </article>
                    <% } %>
                </div>
            </div>

            <p class="gb-server-info">
                หน้านี้ประมวลผลโดยเซิร์ฟเวอร์ (ASP.NET) เมื่อ <%= ThaiDate(DateTime.Now) %>
                | หมายเลข IP ของคุณคือ <%= Request.UserHostAddress %>
            </p>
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
        function updateCount() {
            var box = document.getElementById('gb_message');
            document.getElementById('gb_counter').textContent = box.value.length + ' / 300 ตัวอักษร';
        }

        function validateGuestbook() {
            var name = document.getElementById('gb_name').value.trim();
            var message = document.getElementById('gb_message').value.trim();
            var error = document.getElementById('gb_error');
            error.textContent = '';

            if (name === '') {
                error.textContent = 'กรุณากรอกชื่อของคุณก่อนส่งข้อความ';
                alert('กรุณากรอกชื่อของคุณ');
                document.getElementById('gb_name').focus();
                return false;
            }
            if (message === '') {
                error.textContent = 'กรุณากรอกข้อความก่อนส่ง';
                alert('กรุณากรอกข้อความ');
                document.getElementById('gb_message').focus();
                return false;
            }
            return true;
        }
    </script>
    <script src="script.js"></script>
</body>
</html>
