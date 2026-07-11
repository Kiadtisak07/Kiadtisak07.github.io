/* ============================================================
   homework.js — ระบบการ์ดการบ้านแบบ Dynamic (หน้า homework.html)
   - กดปุ่ม "เพิ่มการ์ดการบ้าน" เพื่อเพิ่มการ์ดใหม่ได้จากหน้าเว็บ
   - การ์ดที่เพิ่มจะถูกเก็บใน localStorage ของเบราว์เซอร์
   - ทุกการ์ดมีปุ่ม "ดูรายละเอียด" (modal) และปุ่ม "ดาวน์โหลด"
   ============================================================ */

(function () {
    'use strict';

    const STORAGE_KEY = 'customHomeworks';

    const container = document.getElementById('hwContainer');
    const addCardBtn = document.getElementById('addCardBtn');
    const formWrap = document.getElementById('hwFormWrap');
    const addForm = document.getElementById('addHwForm');
    const cancelBtn = document.getElementById('cancelAddBtn');

    const modal = document.getElementById('hwModal');
    const modalTitle = document.getElementById('hwModalTitle');
    const modalDetail = document.getElementById('hwModalDetail');
    const modalClose = document.getElementById('hwModalClose');

    if (!container || !modal) {
        return; /* ไม่ใช่หน้า homework */
    }

    /* ---------- อ่าน/บันทึกการ์ดที่ผู้ใช้เพิ่มเอง ---------- */
    const loadCustomCards = () => {
        try {
            const raw = window.localStorage.getItem(STORAGE_KEY);
            const data = raw ? JSON.parse(raw) : [];
            return Array.isArray(data) ? data : [];
        } catch (err) {
            return [];
        }
    };

    const saveCustomCards = (cards) => {
        try {
            window.localStorage.setItem(STORAGE_KEY, JSON.stringify(cards));
        } catch (err) {
            window.alert('ไม่สามารถบันทึกการ์ดลงเบราว์เซอร์ได้');
        }
    };

    /* ---------- หน้าต่างรายละเอียด (Modal) ---------- */
    const openModal = (title, detail) => {
        modalTitle.textContent = title;
        modalDetail.textContent = detail;
        modal.hidden = false;
        document.body.style.overflow = 'hidden';
    };

    const closeModal = () => {
        modal.hidden = true;
        document.body.style.overflow = '';
    };

    modalClose.addEventListener('click', closeModal);
    modal.addEventListener('click', (event) => {
        if (event.target === modal) {
            closeModal();
        }
    });
    document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && !modal.hidden) {
            closeModal();
        }
    });

    /* ปุ่ม "ดูรายละเอียด" ของการ์ดที่เขียนไว้ในไฟล์ HTML (ชุดที่ 2-7) */
    document.querySelectorAll('.hw-view').forEach((btn) => {
        btn.addEventListener('click', () => {
            openModal(btn.dataset.title || 'รายละเอียดการบ้าน', btn.dataset.detail || '');
        });
    });

    /* ---------- สร้างการ์ดใหม่จากข้อมูลที่ผู้ใช้กรอก ---------- */
    const buildCustomCard = (card) => {
        const article = document.createElement('article');
        article.className = 'hw-card show';

        const top = document.createElement('div');
        top.className = 'hw-card-top';

        const badge = document.createElement('span');
        badge.className = 'hw-number';
        badge.textContent = 'การ์ดใหม่';

        const customBadge = document.createElement('span');
        customBadge.className = 'hw-custom-badge';
        customBadge.textContent = 'เพิ่มโดยผู้ใช้';

        top.appendChild(badge);
        top.appendChild(customBadge);

        const title = document.createElement('h3');
        title.textContent = card.title;

        const desc = document.createElement('p');
        desc.className = 'hw-desc';
        desc.textContent = card.desc;

        const buttons = document.createElement('div');
        buttons.className = 'hw-buttons';

        const viewBtn = document.createElement('button');
        viewBtn.type = 'button';
        viewBtn.className = 'btn';
        viewBtn.textContent = 'ดูรายละเอียด';
        viewBtn.addEventListener('click', () => openModal(card.title, card.desc));
        buttons.appendChild(viewBtn);

        if (card.url) {
            const downloadLink = document.createElement('a');
            downloadLink.className = 'btn btn-outline';
            downloadLink.href = card.url;
            downloadLink.textContent = 'ดาวน์โหลด';
            downloadLink.setAttribute('download', '');
            buttons.appendChild(downloadLink);
        }

        const deleteBtn = document.createElement('button');
        deleteBtn.type = 'button';
        deleteBtn.className = 'btn hw-delete';
        deleteBtn.textContent = 'ลบ';
        deleteBtn.addEventListener('click', () => {
            if (!window.confirm('ต้องการลบการ์ด "' + card.title + '" ใช่หรือไม่?')) {
                return;
            }
            const remaining = loadCustomCards().filter((c) => c.id !== card.id);
            saveCustomCards(remaining);
            article.remove();
        });
        buttons.appendChild(deleteBtn);

        article.appendChild(top);
        article.appendChild(title);
        article.appendChild(desc);
        article.appendChild(buttons);
        return article;
    };

    /* แสดงการ์ดที่เคยบันทึกไว้ตอนเปิดหน้า */
    loadCustomCards().forEach((card) => {
        container.appendChild(buildCustomCard(card));
    });

    /* ---------- เปิด/ปิดฟอร์มเพิ่มการ์ด ---------- */
    addCardBtn.addEventListener('click', () => {
        formWrap.hidden = !formWrap.hidden;
        if (!formWrap.hidden) {
            document.getElementById('hwTitle').focus();
        }
    });

    cancelBtn.addEventListener('click', () => {
        addForm.reset();
        formWrap.hidden = true;
    });

    /* ---------- บันทึกการ์ดใหม่ ---------- */
    addForm.addEventListener('submit', (event) => {
        event.preventDefault();

        const card = {
            id: Date.now(),
            title: document.getElementById('hwTitle').value.trim(),
            desc: document.getElementById('hwDesc').value.trim(),
            url: document.getElementById('hwUrl').value.trim()
        };

        if (!card.title || !card.desc) {
            return;
        }

        const cards = loadCustomCards();
        cards.push(card);
        saveCustomCards(cards);

        container.appendChild(buildCustomCard(card));
        addForm.reset();
        formWrap.hidden = true;
    });
}());
