# CLAUDE.md - Stayfindr Marketplace

## Project Overview

Stayfindr Marketplace is Sweden's first B2B platform for UGC (User Generated Content) collaborations within hospitality. The platform connects hotels with influencers to create authentic content.

**Tagline:** "Där hotell möter influencers för äkta innehåll" / "Where creators meet hospitality"

## Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | HTML, CSS, JavaScript (static site) |
| Backend | PocketBase (planned) |
| Payments | Stripe Connect (planned) |
| Storage | Cloudflare R2 (planned) |

This is currently a **clickable prototype** - a static website without backend integration.

## Project Structure

```
stayfindr-v2/
├── index.html              # Landing page / homepage
├── hotel-dashboard.html    # Dashboard for logged-in hotels
├── influencer-dashboard.html # Dashboard for logged-in influencers
├── profile.html            # Profile page (hotel/influencer)
├── find-hotels.html        # Hotel discovery/search page
├── hotel-profile.html      # Hotel profile view
├── create-proposal.html    # Influencer proposal creation
├── deal-flow.html          # Collaboration workflow page
├── content-studio.html     # AI-powered content creation tools
├── review-delivery.html    # Content delivery review page
├── styles.css              # Shared responsive styles & footer
├── shared.js               # Shared JavaScript (theme, i18n, data)
├── StayfindrMarketplace.jsx # React component (alternative design)
└── README.md               # Project documentation
```

## Design System

### Font
- **Primary:** DM Sans (Google Fonts)
- Weights: 400, 500, 600, 700

### Theme Support
The site supports light and dark themes via `data-theme` attribute on `<html>`:

```css
/* Light Theme (default) */
:root {
    --bg-primary: #FFFFFF;
    --bg-secondary: #F9FAFB;
    --text-primary: #111827;
    --text-secondary: #6B7280;
    --border: #E5E7EB;
    --accent: #111827;
    --accent-hover: #374151;
    --success: #10B981;
    --warning: #F59E0B;
    --error: #EF4444;
}

/* Dark Theme */
[data-theme="dark"] {
    --bg-primary: #111827;
    --bg-secondary: #1F2937;
    --text-primary: #F9FAFB;
    --text-secondary: #9CA3AF;
    --border: #374151;
    --accent: #F9FAFB;
    --accent-hover: #E5E7EB;
}
```

### UI Conventions
- **Border radius:** 2px (minimal, business/dashboard style)
- **No gradients** - flat design
- **Max width:** 1200px-1400px for content containers
- Theme stored in `localStorage` as `stayfindr-theme`

## Internationalization (i18n)

The site supports Swedish (sv) and English (en) via `data-i18n` attributes:

```html
<h2 data-i18n="howItWorks.title">Så fungerar det</h2>
```

Translations are defined in `shared.js` and individual HTML files. Language preference is stored in `localStorage` as `stayfindr-lang`.

### Translation Keys Structure
```javascript
translations = {
    sv: {
        nav: { hotels, influencers, howItWorks, pricing, login, logout },
        sidebar: { overview, findHotels, myCollabs, contentStudio, ... },
        stats: { hotels, influencers, collaborations, value, ... },
        howItWorks: { title, subtitle, step1, step2, step3 },
        forHotels: { title, desc, feature1-4, cta },
        forInfluencers: { title, desc, feature1-4, cta },
        // ... more keys
    },
    en: { /* same structure */ }
}
```

## Data Model (PocketBase - Planned)

### Collections
```
users              — Authentication (hotel/influencer/admin)
hotels             — Hotel profiles
influencers        — Influencer profiles
hotel_content_requests — Hotels' content requests
deals              — Collaborations between hotels and influencers
content_deliveries — Delivered content
payments           — Payments via Stripe
notifications      — In-app notifications
reviews            — Reviews after collaboration
```

### Deal Status Flow
```
proposed → accepted → in_progress → delivered → approved → paid
                                        ↓
                               revision_requested
```

## Business Model

| Fee | Amount | When |
|-----|--------|------|
| Registration (influencer) | $10 | Account creation |
| Platform fee | $20 | When delivery is approved |

Payments held in escrow until hotel approves delivery.

## Influencer Ranking System

Score 0-100 based on:
- Follower base (max 25p)
- Completed deals (max 25p)
- Average rating (max 25p)
- Profile completeness (max 10p)
- Activity (max 15p)

| Rank | Score |
|------|-------|
| Gold | 80+ |
| Silver | 60-79 |
| Bronze | 40-59 |

## Key JavaScript Functions (shared.js)

```javascript
// Theme management
initTheme()           // Initialize theme from localStorage
toggleTheme()         // Toggle light/dark
updateThemeIcon(theme) // Update toggle button icon

// Language management
initLang()            // Initialize language from localStorage
changeLang(lang)      // Change language ('sv' or 'en')
applyTranslations(lang) // Apply translations to DOM

// Utilities
getNestedValue(obj, path) // Get nested value by dot notation
initShared()          // Initialize all shared functionality

// Hotel data available in hotelsData array
```

## Development Workflow

### Running Locally
```bash
# Clone the repository
git clone https://github.com/Joa312/stayfindr-v2.git

# Open in browser (no build step required)
open index.html
```

### Making Changes

1. **HTML files** contain page-specific styles in `<style>` tags
2. **styles.css** contains shared responsive styles and footer
3. **shared.js** contains shared JavaScript utilities and translations
4. CSS variables are duplicated in each HTML file for self-contained pages

### Responsive Breakpoints
```css
@media (max-width: 1024px) { /* Tablet */ }
@media (max-width: 768px)  { /* Small tablet */ }
@media (max-width: 640px)  { /* Mobile */ }
@media (max-width: 380px)  { /* Extra small */ }
```

## Conventions for AI Assistants

### When Editing Styles
- Use CSS custom properties (variables) for colors
- Maintain 2px border-radius convention
- Keep responsive breakpoints consistent
- Duplicate CSS variables in each HTML file's `<style>` block

### When Adding Translations
- Add keys to both `sv` and `en` objects in shared.js
- Use `data-i18n` attribute on elements
- Follow existing key naming: `section.subsection.item`

### When Adding Pages
- Copy structure from existing pages (header, sidebar, footer)
- Include link to `styles.css` and `shared.js`
- Define CSS variables in page's `<style>` block
- Call `initShared()` or rely on auto-initialization

### Hotel Categories
- luxury
- boutique
- budget
- chain

### File Naming
- Use kebab-case for HTML files: `find-hotels.html`
- Use camelCase for JavaScript: `initTheme()`
- Use CSS class naming: `.hotel-card`, `.btn-primary`

## Roadmap Status

- [x] Mockup v1 (dark theme)
- [x] Mockup v2 (light theme, dashboard style)
- [x] Clickable prototype (multiple views)
- [ ] Theme toggle (light/dark) - implemented
- [ ] Language support (SV/EN) - implemented
- [ ] PocketBase integration
- [ ] Stripe Connect integration
- [ ] Beta launch

## License

Private project. All rights reserved.
