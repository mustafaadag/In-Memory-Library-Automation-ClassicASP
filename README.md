# In-Memory Library Automation (Classic ASP)

A lightweight, premium web-based Library Management Automation system built entirely using **Classic ASP (VBScript)**. 

What makes this project unique is its architecture: instead of relying on an external SQL database server, it models and maintains a fully operational **In-Memory CRUD ecosystem** using advanced string-tokenization and serialization directly inside a global server-side `Session` storage.

The frontend is completely rewritten with an ultra-modern **Glassmorphic / Aurora Neon** dark UI layout.

---

## 🚀 Architectural & System Features

* [cite_start]**In-Memory String Tokenization:** Simulates structured database tables within flat server memory using unique structural delimiters (`|` for rows, `;` for columns)[cite: 24, 31, 47, 48].
* [cite_start]**Dynamic Data Manipulation:** Implements row-level insertion, filtering, and row deletion through native VBScript parsing mechanisms (`Split`, loops, tracking indices)[cite: 24, 31, 52, 53].
* [cite_start]**Advanced Real-Time Search Engine:** Case-insensitive global lookup mechanism scanning across both book titles and authors simultaneously using VBScript `InStr` evaluations[cite: 23, 25, 26].
* [cite_start]**Input Injection Sanitization:** Form sanitation layers that automatically purge database markers (`|` and `;`) from user inputs to shield the string schema from data corruption[cite: 46].
* [cite_start]**Full Form Validation Suite:** Backend server data checks analyzing character boundaries (e.g., minimum name lengths) and data type restrictions (e.g., historical Gregorian bounds) before saving[cite: 41, 42, 43].
* [cite_start]**Dynamic System Code Engine:** Sub-string manipulation routine that auto-generates a cryptographic look-alike tracking code using specific slices of metadata (`Left` and `Mid`)[cite: 34].

---

## 🛠️ Technology Stack

* **Backend Environment:** Classic ASP (VBScript Engine)
* [cite_start]**Memory Management:** Server-Side HTTP Sessions (Flat String Tokenization) [cite: 24, 31]
* **Frontend UI Layout:** HTML5, CSS3 Custom Properties (Glassmorphism & Radial Aurora Glow effects)

---

## 📂 Project Tree

```text
├── index.asp          # Dashboard displaying the primary action deck and search form
├── ara.asp            # Real-time multi-column search execution and lookup tables
├── ekle.asp           # Data input portal with local validation criteria
├── eklekaydet.asp     # Validation backend, sanitization filters, and session append core
├── detay.asp          # Isolated metadata card rendering specific book profiles
├── sil.asp            # Vector splice logic purging rows and updating arrays
└── style.css          # Core visual theme providing the Glassmorphism aesthetic