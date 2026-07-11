/* ============================================================
   script.js — สคริปต์ส่วนกลางของทุกหน้า
   Portfolio เกียรติศักดิ์ ปรีชานนท์ (6810301018) — การบ้าน HW 8
   ============================================================ */

/* บอก CSS ว่าเบราว์เซอร์นี้เปิด JavaScript อยู่ (ใช้กับเอฟเฟกต์ reveal) */
document.documentElement.classList.remove('no-js');
document.documentElement.classList.add('js');

/* ==================== เปิด/ปิดเมนูบนจอมือถือ ==================== */
const menuIcon = document.querySelector('#menu-icon');
const navbar = document.querySelector('.navbar');

if (menuIcon && navbar) {
    menuIcon.addEventListener('click', () => {
        const isOpen = navbar.classList.toggle('active');
        menuIcon.classList.toggle('open', isOpen);
        menuIcon.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
    });
}

/* ==================== แถบเมนูติดขอบบนเมื่อเลื่อนหน้า ==================== */
const header = document.querySelector('.header');

window.addEventListener('scroll', () => {
    if (header) {
        header.classList.toggle('sticky', window.scrollY > 100);
    }

    /* ปิดเมนูมือถืออัตโนมัติเมื่อผู้ใช้เลื่อนหน้า */
    if (menuIcon && navbar && navbar.classList.contains('active')) {
        navbar.classList.remove('active');
        menuIcon.classList.remove('open');
        menuIcon.setAttribute('aria-expanded', 'false');
    }
});

/* ==================== เอฟเฟกต์ค่อย ๆ ปรากฏเมื่อเลื่อนถึง ==================== */
const revealElements = document.querySelectorAll('[data-reveal]');

if ('IntersectionObserver' in window && revealElements.length > 0) {
    const revealObserver = new IntersectionObserver((entries) => {
        entries.forEach((entry) => {
            if (entry.isIntersecting) {
                entry.target.classList.add('show');
                revealObserver.unobserve(entry.target);
            }
        });
    }, { rootMargin: '0px 0px -60px 0px', threshold: 0.1 });

    revealElements.forEach((el) => {
        /* สิ่งที่อยู่ในจอตั้งแต่เปิดหน้า ให้แสดงทันที ที่เหลือค่อยโผล่ตอนเลื่อนถึง */
        if (el.getBoundingClientRect().top < window.innerHeight) {
            el.classList.add('show');
        } else {
            revealObserver.observe(el);
        }
    });
} else {
    /* เบราว์เซอร์เก่า: แสดงทุกอย่างทันที */
    revealElements.forEach((el) => el.classList.add('show'));
}

/* ==================== เอฟเฟกต์พิมพ์ข้อความ (หน้าแรก) ==================== */
const typedEl = document.querySelector('.multiple-text');

if (typedEl) {
    const words = ['นักศึกษาปริญญาตรี', 'นักศึกษาวิศวกรรมคอมพิวเตอร์'];
    let wordIndex = 0;
    let charIndex = 0;
    let deleting = false;

    const typeLoop = () => {
        const word = words[wordIndex];
        charIndex = deleting ? charIndex - 1 : charIndex + 1;
        typedEl.textContent = word.slice(0, charIndex);

        let delay = deleting ? 60 : 130;
        if (!deleting && charIndex === word.length) {
            delay = 1600;              /* พิมพ์ครบคำแล้ว หยุดพักก่อนเริ่มลบ */
            deleting = true;
        } else if (deleting && charIndex === 0) {
            deleting = false;          /* ลบหมดแล้ว เปลี่ยนไปคำถัดไป */
            wordIndex = (wordIndex + 1) % words.length;
            delay = 500;
        }
        window.setTimeout(typeLoop, delay);
    };

    typeLoop();
}

/* ==================== ฟอร์มติดต่อ: ส่งข้อความผ่านแอปอีเมล ==================== */
const contactForm = document.querySelector('#contactForm');

if (contactForm) {
    contactForm.addEventListener('submit', (event) => {
        event.preventDefault();

        const fullName = document.getElementById('fullName').value;
        const emailAddress = document.getElementById('emailAddress').value;
        const mobileNumber = document.getElementById('mobileNumber').value;
        const emailSubject = document.getElementById('emailSubject').value;
        const messageContent = document.getElementById('messageContent').value;

        const emailBody =
            'ชื่อ-นามสกุล: ' + fullName + '\n' +
            'อีเมล: ' + emailAddress + '\n' +
            'เบอร์โทรศัพท์: ' + mobileNumber + '\n\n' +
            'ข้อความ:\n' + messageContent;

        window.location.href = 'mailto:kiadtisakpreechanon05@gmail.com'
            + '?subject=' + encodeURIComponent(emailSubject)
            + '&body=' + encodeURIComponent(emailBody);
    });
}
