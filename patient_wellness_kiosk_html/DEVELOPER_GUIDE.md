# Santhi Nursing Home Patient Kiosk – Developer Guide

This guide explains how to update the kiosk without having to understand the whole application.

## 1. Project files

| File | Purpose | When to edit |
|---|---|---|
| `index.html` | Main page shell: hospital header, language selector, app area and footer | Change the top header, logo, page title or footer |
| `styles.css` | All colours, spacing, card layouts, images and mobile responsive rules | Change appearance, font size, photo size or layout |
| `app.js` | Application data, screen templates, navigation and actions | Change doctors, facilities, insurance providers, translations or behaviour |
| `README.txt` | Setup and operational notes | Read before installing or sharing the kiosk |
| `DEVELOPER_GUIDE.md` | This update guide | Use as a reference while editing |
| `START_LAN_SERVER.bat` | Starts the local web server on Windows | Normally no changes required |

## 2. Recommended update workflow

1. Copy the complete project folder as a backup. Example: `patient_wellness_kiosk_backup`.
2. Open the project folder in Visual Studio Code (recommended) or another code editor.
3. Use **Ctrl + F** to search for the section name shown below.
4. Change only the required text or data. Keep commas, quotation marks, brackets and object property names intact.
5. Save the file and refresh the browser with **Ctrl + F5**.
6. Test both Malayalam and English, desktop and mobile layouts, and the relevant screen.
7. Keep a dated backup after a successful update.

## 3. Where to update common information

Open `app.js` and use Ctrl + F:

| What you want to update | Search for this exact label |
|---|---|
| English and Malayalam interface text | `LANGUAGE TEXT` |
| Quiz questions and answers | `HEALTH QUIZ DATA` |
| Healthy living tips | `HEALTH TIPS DATA` |
| Default hospital name, phone and departments | `DEFAULT HOSPITAL INFO` |
| Doctor names, qualifications and departments | `DOCTOR DIRECTORY DATA` |
| Doctor photo URLs | `OFFICIAL DOCTOR IMAGE URLS` |
| Facility names, descriptions and photos | `HOSPITAL FACILITIES DATA` |
| Insurance provider names and categories | `INSURANCE PROVIDER DATA` |
| Main home page cards | `function home()` |
| Doctor listing card design | `function doctors()` |
| Page navigation | `PAGE ROUTER` |
| Buttons, forms and save/delete behaviour | `EVENT HANDLERS` |

### Add or edit a doctor

Find `DOCTOR DIRECTORY DATA` in `app.js`. Each doctor is one JavaScript object. Follow the same pattern:

```js
{
  name: "Dr. Example Name",
  qualification: "MBBS, MD",
  department: "General Medicine",
  experience: "Please confirm with reception",
  time: "Please contact reception",
  days: "Please confirm with reception",
  offdays: "Please confirm with reception",
  fee: "Please confirm with reception",
  about: "Short, verified doctor profile."
}
```

Add a comma between doctor objects, but do not add a comma after the final object. Only publish verified qualifications and schedules. The official doctor photo URL list is a separate section; check the doctor-to-image order before changing it. A wrong order can show a different person's image.

### Change a doctor image

Find `OFFICIAL DOCTOR IMAGE URLS`. Replace the URL for the matching doctor. Use a direct image address ending in a supported image format where possible. Check the image in a browser before using it. The image list is matched to the doctor list by position, so preserve the order.

### Change a facility

Find `HOSPITAL FACILITIES DATA` inside `function facilities()`. Copy an existing facility item and update its title, description and image address. Keep the same property/array structure as the existing entries. Confirm the service details with hospital management before publishing.

### Change insurance providers

Find `INSURANCE PROVIDER DATA` inside `function insurance()`. Edit only the provider list that is displayed by this kiosk. Confirm current network status with the hospital cashless team; a listing does not guarantee cashless approval.

## 4. Change the design

Open `styles.css` and search for the relevant class name. Examples:

- `.doctor-photo` / `.doctor-photo-wrap` – doctor image display and size.
- `.doctor-grid` / `.doctor-card` – doctor directory layout.
- `.facility` or facility-related classes – facility cards.
- `.insurance-provider-card` – insurance provider cards.
- `.topbar` – top header.
- `@media` – mobile and tablet responsive rules.

For full doctor photos, use `object-fit: contain` on `.doctor-photo`. Use `object-fit: cover` only when you intentionally want the image edges cropped.

## 5. Change the hospital logo or footer

Open `index.html`:

- Search `santhi-hospital-logo.png` to change the logo image address.
- Search `<footer>` to edit the bottom disclaimer text.
- Search `header-call` to update the reception telephone link. Keep the `tel:` format and verify the number.

## 6. Run and test on Windows

### Open on the same computer

Double-click `index.html` to preview the static app. Some browser features may work better when using the local server.

### Open on computers and phones on the same Wi-Fi

1. Install Python 3 on the Windows host computer.
2. Double-click `START_LAN_SERVER.bat`.
3. Find the host computer's IPv4 address using `ipconfig`.
4. On another device on the same trusted network, open `http://HOST-IP:8080`.
5. Keep the server window open while using the kiosk.

## 7. Important technical limitations

- This is a static HTML/CSS/JavaScript kiosk. It does not use a central hospital database.
- Changes made in Staff Settings are saved in that browser's `localStorage`. They do not automatically appear on another computer or tablet.
- The demo staff password is present in client-side JavaScript. It is not secure authentication and must not protect patient records.
- Doctor and facility images hosted on external websites need an internet connection. If a source image URL changes, that image may stop loading.
- Do not add patient names, phone numbers, diagnoses, insurance documents or other patient-identifiable information to this static kiosk.
- Do not publish unverified doctor schedules, fees, insurance acceptance or clinical claims.

## 8. Future recommended structure

For a larger version, move the application towards this structure:

```text
santhi-kiosk/
├── index.html
├── assets/
│   ├── images/
│   └── icons/
├── css/
│   └── styles.css
├── js/
│   ├── app.js          # navigation and app startup
│   ├── data.js         # doctors, facilities and insurance data
│   ├── translations.js # Malayalam and English text
│   ├── screens/        # one file per screen
│   └── services/       # storage and API functions
├── README.txt
└── DEVELOPER_GUIDE.md
```

The current project keeps the existing filenames so it remains easy to run and does not break existing setup steps. The section labels in `app.js` and this guide provide a clear path for future edits.


## 9. Update online appointment and insurance request links

Open `app.js` and search for `QUICK LINKS`. Both URLs are kept together near the top:

- `doctorAppointment` — doctor appointment booking page.
- `insuranceRequest` — cashless insurance request page.

Replace only the URL inside the quotation marks. Keep the `https://` prefix, quotation marks and comma.

Current destinations:
- Doctor appointment booking: `https://snhpkm.vercel.app/`
- Cashless insurance request: `https://aneesh662.github.io/inssnh/`

The two shortcut cards appear on the home screen below the main service cards. Their labels switch between Malayalam and English automatically. They open in a new browser tab.

**Patient notice:** The appointment website describes WhatsApp submission as an appointment request, not a confirmed appointment. Patients should wait for hospital confirmation. Insurance requests remain subject to policy terms, insurer/TPA authorisation and hospital approval.


## 10. Mobile app installation (PWA)

This project now includes Progressive Web App (PWA) support.

- `manifest.webmanifest` controls the app name, icon, colours and standalone display.
- `app-icon.svg` is the home-screen app icon.
- `service-worker.js` caches the main app files so the basic kiosk shell can reopen when offline.
- `index.html` contains the top `＋` install button and browser installation logic.
- `styles.css` contains mobile layout and install-button styling.

### How to install on Android

1. Publish the application using HTTPS (for example, your Vercel site).
2. Open the published address in Chrome.
3. Tap the `＋` button at the top. If Chrome does not show its install prompt, use Chrome menu → **Install app** or **Add to Home screen**.
4. Open the new Santhi Nursing Home icon from the phone home screen.

### Important
The install button is controlled by the browser. It may show a browser install prompt only when the site meets the browser's PWA requirements. The app must be served from HTTPS or localhost; opening `index.html` directly as a file does not enable PWA installation. The app shell is cached, but doctor/facility/provider images and the linked booking/insurance websites need internet access.
