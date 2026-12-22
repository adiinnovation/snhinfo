SANTHI NURSING HOME - PATIENT KIOSK
HTML / CSS / JAVASCRIPT EDITION

INCLUDED
- Hospital information and contact panel for Santhi Nursing Home, Punnayurkulam
- Dedicated Hospital Facilities section with detailed cards for 24/7 Casualty, 24-hour Pharmacy, 24-hour Laboratory, Digital X-Ray, ICU and Operation Theatre
- Cashless Insurance section embedding the original Santhi Nursing Home cashless request page, preserving its logo/images, provider/TPA list, form fields and WhatsApp submission workflow
- Facility descriptions adapted from the official hospital website with links to relevant official pages and reception enquiry actions
- Reception click-to-call
- WhatsApp appointment/enquiry link
- Official hospital website link
- Departments and searchable/filterable doctor directory
- 25 doctor/staff entries listed in the hospital's public Doctors directory
- Doctor profile popups with qualifications, speciality, photo/image, and availability details
- Weekly off-day information where published (Dr. M.A. Vinod: Friday is listed as unavailable)
- Department filter
- BMI calculator, health quiz and healthy living tips
- Responsive design for reception display, tablet and mobile
- English / Malayalam interface labels
- Browser-only staff settings

OFFICIAL DIRECTORY SOURCE
Doctor names, qualifications and images are based on:
https://santhinursinghome.com/doctors
Departments:
https://santhinursinghome.com/departments
Contact:
https://santhinursinghome.com/contactus

IMPORTANT DATA ACCURACY NOTES
- The hospital website does not publish consultation timings, consultation fees, years of experience or weekly off days for most doctors.
- Those fields are clearly marked "Please contact reception" / "Not published online". Do not assume a doctor is available from the profile.
- The hospital website itself uses generic doctor illustrations for some profiles. Where the website shows an illustration instead of an actual portrait, this kiosk uses that same official image; it does not invent a real portrait.
- Doctor lists and schedules may change. Hospital staff should verify every profile before displaying to patients.
- The website lists Dr. M.A. Vinod as "Except Fridays"; this has been represented as Friday unavailable.
- WhatsApp booking opens a prefilled message to the official website's published booking phone number (+91 8606 252 280). Confirm that this number is WhatsApp-enabled with reception before public use.

OPEN ON ONE COMPUTER
Double-click index.html.

ACCESS ON ALL DEVICES OVER WI-FI / LAN
1. Copy the folder to the Windows host computer.
2. Install Python 3 if needed.
3. Double-click START_LAN_SERVER.bat.
4. On the host PC, run ipconfig and find the active adapter's IPv4 address.
5. On another device connected to the same trusted Wi-Fi/LAN, open:
   http://HOST-IP:8080
6. Keep the server window open. Press Ctrl+C to stop it.
7. Allow Python through Windows Firewall on PRIVATE networks only if prompted.

STAFF SETTINGS
Initial demo password: ChangeMe123!
This is not secure authentication. The password is visible in JavaScript source. Do not use this for sensitive or patient records.

DATA STORAGE LIMITATION
This is a static frontend-only app. Staff settings and doctor edits are saved in each browser's localStorage and do not sync between devices. The public doctor directory is preloaded in app.js. A central backend/database (Flask + SQLite, for example) is required for shared edits across all reception devices.

PRIVACY & CLINICAL SAFETY
Do not collect patient names, phone numbers, diagnoses or medical records in this demo. The BMI calculator and health tips are general education, not diagnosis. Have clinical staff review all health content.


CASHLESS INSURANCE FORM
- Original application: https://aneesh662.github.io/inssnh/
- The kiosk embeds this live page so the original provider list, branding/images, form and WhatsApp submission remain the same.
- The linked page displays 25 insurance company / TPA providers and asks for patient name, age, room number (optional), house name, place, district, doctor, contact number and WhatsApp number.
- The page instructs patients to keep their insurance card / policy details and Aadhaar card or another photo ID ready.
- The page states that the entered details are included in a WhatsApp message to the hospital team. The patient should review the message before sending.
- Cashless team contact numbers shown on the linked page: 92078 61643 and 80759 16160.
- If the embedded page is blocked by the browser, open it using the "Open full Cashless Insurance form" link.
- Cashless approval / eligibility is determined by the insurer or TPA. The kiosk does not approve claims.


CASHLESS INSURANCE DIRECTORY (INFORMATION ONLY)
- Shows the 25 insurance companies / TPAs listed on https://aneesh662.github.io/inssnh/
- Displays the provider logos from the original directory and includes a provider search box.
- No patient details are collected and no cashless request form is embedded in this kiosk section.
- Cashless Insurance Team: +91 92078 61643 / +91 80759 16160.
- Hospital Reception: +91 8606 252 280.
- Website: https://www.santhinursinghome.com
- Patients should keep their insurance card / policy details and Aadhaar card or another photo ID ready.
- Provider listing does not guarantee cashless eligibility or approval. Contact the hospital office and insurer / TPA to confirm current network status and policy-specific requirements.
- Provider names and logo file sequence are sourced from the original page's public app.js and assets.


ADVANCED BILINGUAL KIOSK UPDATE
- Default interface language: Malayalam. English is the second option in the language selector.
- Language choice is remembered in the current browser.
- Home screen priority order: 1) Hospital Facilities, 2) Doctors & Departments, 3) Cashless Insurance, followed by Hospital Guide, BMI, Health Quiz and Healthy Living.
- Removed outgoing website links, insurance website links, and WhatsApp website links from the patient-facing interface. Phone links remain available to call the hospital.
- Insurance company logos are represented by locally rendered initials, avoiding third-party image requests.
- Added a refreshed responsive interface with priority service cards, touch-friendly controls, improved contrast, focus states, hover feedback and reduced-motion support.
- The kiosk remains a static browser app. Local settings are stored per browser and do not sync across devices.


TECHNICAL / PRIVACY NOTES
- Patient-facing screens do not contain outbound links to hospital websites, insurance websites or third-party WhatsApp pages. Telephone links are retained for direct calls.
- This is a frontend kiosk, not a connected hospital information system. It does not provide live doctor rosters, live insurance eligibility, claim authorisation, patient registration or central data synchronisation.


OFFICIAL SOURCE IMAGES / DIRECTORY UPDATE
- Doctor names, qualifications and official directory image URLs are mapped in the same order as the Santhi Nursing Home public Doctors page: https://www.santhinursinghome.com/doctors
- Facility descriptions and images use the hospital's published Facilities pages and uploaded facility slider images: https://www.santhinursinghome.com/facilities
- The 25 insurance provider names, provider categories, and image filenames (assets/logos/provider-01.png through provider-25.png) are taken from the supplied Cashless Insurance page source: https://aneesh662.github.io/inssnh/
- Hospital logo uses the logo asset from the supplied Cashless Insurance page.
- These are image display sources only; the kiosk does not create outbound navigation links to those sites. Internet access is required to load these remote images. Insurance logos and the hospital logo use the verified raw GitHub asset paths.
- The hospital Doctors directory contains some generic doctor illustration placeholders as well as portrait photos. The kiosk displays the images as published and does not represent every illustration as an actual doctor photograph.
- Insurance provider listing is not a guarantee of cashless approval. Patients must confirm policy eligibility and current provider availability with the hospital Cashless Insurance Team.
- Cashless office numbers published on the supplied page: +91 92078 61643 and +91 80759 16160. Hospital reception: +91 8606 252 280.

SOURCE CODE ORGANISATION / EASY UPDATES
- Read DEVELOPER_GUIDE.md before editing the project.
- app.js now includes clearly labelled sections for language text, quiz data, healthy tips, hospital defaults, doctor directory data, doctor images, page rendering, facilities, insurance, routing and event handlers.
- styles.css includes a section map. Search class names such as .doctor-photo, .doctor-grid and .topbar to find the correct styling.
- index.html includes comments explaining the header, main app area and script loading.
- Recommended editor: Visual Studio Code. Use Ctrl+F to find the section label, make a backup, edit one section at a time and test both languages.
- See DEVELOPER_GUIDE.md for examples and step-by-step update instructions.


ONLINE PATIENT SERVICE SHORTCUTS
--------------------------------
1. Book Doctor Appointment: https://snhpkm.vercel.app/
2. Cashless Insurance Request: https://aneesh662.github.io/inssnh/

To change either link, open app.js and search for QUICK LINKS.
Replace the URL inside the quotation marks. See DEVELOPER_GUIDE.md.


MOBILE APP INSTALLATION
-----------------------
The project now supports PWA installation. Host it on HTTPS, open it in Chrome,
and tap the + button in the top bar. If no prompt appears, use Chrome menu >
Install app / Add to Home screen. Do not open index.html directly for install.
The service worker caches the main app files; remote images and linked services
still need an internet connection.
