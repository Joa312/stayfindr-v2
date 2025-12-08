# Stayfindr Development Guidelines

## Projektöversikt
- **Typ:** Klickbar HTML/CSS/JS prototyp för B2B UGC-plattform
- **Målgrupp:** Hotell + Influencers i Sverige
- **Design:** Business/dashboard-stil med DM Sans, border-radius: 2px

---

## Varje Gång Checklista

### Innan du börjar
- [ ] Läs `progress/claude-progress.md` för att förstå nuvarande status
- [ ] Kolla git status för att se eventuella uncommittade ändringar
- [ ] Förstå uppgiften fullständigt innan implementation

### Under utveckling
- [ ] Följ designsystemet (se nedan)
- [ ] Testa ändringar i webbläsaren
- [ ] Uppdatera alla relaterade sidor om ändringen påverkar flera vyer

### Efter varje uppgift
- [ ] Testa funktionaliteten manuellt
- [ ] Uppdatera `progress/claude-progress.md` med vad som gjorts
- [ ] Committa ändringarna med tydligt meddelande
- [ ] Lämna projektet i ett fungerande tillstånd

---

## Designsystem

### Typografi
- **Font:** DM Sans (Google Fonts)
- **Rubriker:** font-weight: 700
- **Brödtext:** font-weight: 400-500

### Färger (CSS Variables)
```css
--primary-color: #2563eb;    /* Blå - CTAs och huvudaktioner */
--secondary-color: #64748b;  /* Grå - sekundär text */
--success-color: #22c55e;    /* Grön - godkänt/framgång */
--warning-color: #f59e0b;    /* Orange - varningar */
--error-color: #ef4444;      /* Röd - fel */
--bg-color: #ffffff;         /* Bakgrund */
--text-color: #1e293b;       /* Primär text */
```

### Komponenter
- **Border-radius:** 2px (konsekvent genom hela appen)
- **Knappar:** Fylld för primär, outlined för sekundär
- **Kort:** Subtil skugga med vit bakgrund
- **Spacing:** 8px-system (8, 16, 24, 32, 48, 64px)

### Responsiv Design
- **Desktop:** > 1024px
- **Tablet:** 768px - 1024px
- **Mobil:** < 768px

---

## Filstruktur

```
stayfindr-v2/
├── index.html              # Landing page
├── hotel-dashboard.html    # Hotell-dashboard
├── influencer-dashboard.html # Influencer-dashboard
├── profile.html            # Profilsida
├── hotel-profile.html      # Hotellprofil (publik)
├── find-hotels.html        # Hitta hotell
├── deal-flow.html          # Deal-hantering
├── create-proposal.html    # Skapa förslag
├── content-studio.html     # Innehållsstudio
├── review-delivery.html    # Granska leverans
├── styles.css              # Gemensamma stilar
├── shared.js               # Delad JavaScript & data
├── progress/
│   └── claude-progress.md  # Framstegsspårning
└── CLAUDE.md               # Denna fil
```

---

## Vanliga Uppgifter

### Lägga till ny sida
1. Kopiera strukturen från liknande sida
2. Inkludera `<link>` till styles.css
3. Inkludera `<script>` till shared.js
4. Lägg till navigation i header
5. Uppdatera footer med samma layout
6. Testa responsiv design

### Uppdatera gemensam komponent
1. Identifiera alla sidor som använder komponenten
2. Gör ändringen konsekvent på alla sidor
3. Testa varje sida individuellt

### Lägga till ny data
1. Lägg till i shared.js under rätt sektion
2. Följ befintlig datastruktur
3. Uppdatera vyer som ska visa datan

---

## Git Workflow

### Branch-namn
```
claude/[feature-name]-[session-id]
```

### Commit-meddelanden (på engelska)
```
Add: [ny funktionalitet]
Update: [förbättring av befintlig feature]
Fix: [buggfix]
Refactor: [kodförbättring utan ny funktionalitet]
Style: [CSS/design ändringar]
```

### Exempel
```bash
git add .
git commit -m "Add responsive navigation menu"
git push -u origin claude/feature-branch-abc123
```

---

## Kvalitetskontroll

### Innan commit, kontrollera:
- [ ] Inga console.log kvar i produktionskod
- [ ] Inga hårdkodade testdata som ska tas bort
- [ ] CSS fungerar i både ljust och mörkt tema
- [ ] Mobilvy fungerar korrekt
- [ ] Alla länkar fungerar
- [ ] Inga trasiga bilder

### Vanliga misstag att undvika:
- Glömma att uppdatera alla sidor vid gemensam ändring
- Inkonsekvent spacing eller border-radius
- Saknad responsiv design
- Trasiga externa länkar

---

## Progress Tracking Format

Uppdatera `progress/claude-progress.md` enligt:

```markdown
## [Datum] - Session [ID]

### Gjort
- Beskrivning av utförd uppgift
- Vilka filer som ändrades

### Nästa steg
- Vad som bör göras härnäst

### Kända problem
- Eventuella buggar eller issues
```

---

## Kontakt & Resurser

- **Repo:** github.com/Joa312/stayfindr-v2
- **Design:** Business/dashboard-stil, ingen gradient
- **Språk:** Svenska primärt, engelska i kod
