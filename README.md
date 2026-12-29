# Saqi Digital Agency - Production Website

A modern, high-performance, fully responsive website for **Saqi Digital Agency**.

Built with modern semantic **HTML5**, **CSS3 (Custom Design System & Glassmorphism)**, and **Vanilla JavaScript (ES6+)**. Fully functional out of the box with zero build steps or software dependencies required.

---

## 🌟 Key Features

1. **Dual Navigation Architecture**:
   - Seamless Single Page Application (SPA) smooth-scrolling experience on `index.html`.
   - Dedicated standalone pages (`about.html`, `services.html`, `portfolio.html`, `team.html`, `contact.html`).

2. **English & Urdu Bilingual Support (RTL Engine)**:
   - One-click language switcher (`EN` / `اردو`).
   - Automatic Right-to-Left (`dir="rtl"`) layout transformation with authentic Urdu typography (`Noto Sans Arabic` & `Noto Nastaliq Urdu`).
   - Comprehensive translation dictionaries covering all sections, forms, and services.

3. **Dark & Light Mode Switcher**:
   - Sleek dark theme by default with glowing gradients and glassmorphism.
   - Clean, professional high-contrast light theme.
   - User preference saved automatically in `localStorage`.

4. **6 Core Required Services**:
   - **Website Development**
   - **Graphic Designing**
   - **SEO Optimization**
   - **Social Media Marketing**
   - **AI Automation**
   - **Business Solutions**
   - Includes interactive **"Learn More & Pricing"** modals with deliverables checklists and instant inquiry transfer.

5. **Dynamic Portfolio Gallery**:
   - Filter projects smoothly by category: *All*, *Web Development*, *Graphic & UI/UX*, *SEO & Marketing*, *AI & Automation*.
   - Interactive project preview modal with high-resolution imagery and case study details.

6. **Interactive Contact Form & Lead System**:
   - Client-side validation for required fields and email formatting.
   - Simulated realistic API submission with loading spinner state.
   - Stores inquiries in browser `localStorage` (`saqi_agency_inquiries`).
   - Success modal with instant confirmation feedback.

7. **Instant WhatsApp Integration**:
   - Floating pulsing WhatsApp button on all pages.
   - Pre-filled custom greeting message in English and Urdu.
   - Embedded WhatsApp buttons in Hero, Services, and Contact sections.

8. **Animations & Micro-interactions**:
   - Live number counters on stats (250+ Projects, 99% Satisfaction, 8+ Years, 150+ Clients).
   - Sticky glassmorphic navbar with scroll-spy active link indicators.
   - Smooth FAQ accordion with animated transitions.
   - Back to top floating button.

---

## 📁 File Structure

```text
saqi-digital-agency/
│
├── index.html            # Main flagship all-in-one responsive website
├── about.html            # Dedicated About Us page
├── services.html         # Dedicated Our Services page with 6 service cards & modals
├── portfolio.html        # Dedicated Portfolio & Case Studies gallery
├── team.html             # Dedicated Leadership & Specialists page
├── contact.html          # Dedicated Contact page with interactive form & details
│
├── assets/
│   ├── css/
│   │   └── style.css     # Master CSS (Variables, Glassmorphism, Animations, RTL)
│   ├── js/
│   │   ├── main.js       # App logic, theme toggle, modals, counters, validation
│   │   └── translations.js # Complete English & Urdu language dictionaries
│   └── images/           # Local assets folder (external CDN images utilized)
│
└── README.md             # Project documentation & deployment guide
```

---

## 🚀 How to Open and View

No Node.js, Python, or local build servers are required!

1. Open your File Explorer and navigate to:
   ```
   c:\Users\saqi\Downloads\saqi-digital-agency\
   ```
2. Double-click `index.html` (or right-click and choose **Open with Google Chrome / Microsoft Edge / Firefox**).
3. The entire website will load immediately with all animations, fonts, and interactive features working smoothly.

---

## ⚙️ How to Customize

- **Change WhatsApp Number**: Open `assets/js/main.js` and edit the `phoneNumber` variable in `window.openAgencyWhatsApp`:
  ```javascript
  const phoneNumber = "923001234567"; // Replace with your phone number (with country code, no +)
  ```
- **Edit Text & Urdu Translations**: Open `assets/js/translations.js` to modify any copy in both English and Urdu.
- **View Stored Inquiries**: Open Developer Tools (`F12`) in your browser > Application > Local Storage > `saqi_agency_inquiries`.

---

© 2026 Saqi Digital Agency. All Rights Reserved.
