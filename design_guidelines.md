# Design Guidelines: Personal AI Functional Medicine Doctor

## Design Approach

**Selected Approach**: Design System Hybrid (Material Design + Apple HIG)
- **Primary System**: Material Design 3 for data-heavy components, form inputs, and structured health information
- **Secondary Influence**: Apple HIG minimalism for the AI consultation interface and overall aesthetic restraint
- **Reference Inspiration**: One Medical (clean professionalism), Apple Health (data clarity), Headspace (calming wellness focus)

**Core Principles**:
1. **Trust Through Clarity**: Medical information demands precision and transparency in design
2. **Calm Professionalism**: Avoid clinical sterility; embrace soft, approachable healthcare aesthetics
3. **Data Hierarchy**: Multi-layered health information needs clear visual organization
4. **Privacy Signals**: Visual cues that reinforce data security and local storage

## Color Palette

**Light Mode**:
- Primary: 210 100% 45% (Trustworthy medical blue - professional yet approachable)
- Primary Variant: 210 95% 35% (Deeper blue for emphasis)
- Background: 210 20% 98% (Soft blue-tinted white, not harsh pure white)
- Surface: 0 0% 100% (Pure white for cards and elevated surfaces)
- Text Primary: 210 15% 15% (Nearly black with subtle blue undertone)
- Text Secondary: 210 10% 45% (Muted blue-gray)
- Success: 145 65% 42% (Health/wellness green)
- Warning: 35 90% 55% (Warm amber for cautions)
- Error: 0 70% 50% (Medical red for critical alerts)

**Dark Mode**:
- Primary: 210 85% 60% (Softer blue for dark backgrounds)
- Primary Variant: 210 90% 70% (Lighter accent)
- Background: 210 15% 8% (Deep blue-black, not pure black)
- Surface: 210 12% 12% (Elevated surfaces)
- Text Primary: 210 10% 95% (Soft white)
- Text Secondary: 210 8% 65% (Muted light gray)

**Accent Colors** (Use sparingly):
- Wellness Accent: 160 60% 50% (Calming teal for positive health indicators)
- Focus/Active: Primary color at 100% saturation

## Typography

**Font Families**:
- **Primary (UI & Body)**: 'Inter', -apple-system, system-ui, sans-serif
- **Data/Numeric**: 'JetBrains Mono', 'SF Mono', monospace (for health metrics, vitals)
- **Headings**: 'Inter' with increased letter-spacing (0.02em) and font-weight: 600-700

**Type Scale**:
- Display (Hero/Dashboard Title): text-4xl to text-5xl, font-semibold
- H1 (Section Headers): text-3xl, font-semibold
- H2 (Card Headers): text-xl, font-semibold  
- H3 (Subsections): text-lg, font-medium
- Body: text-base, font-normal
- Small (Metadata): text-sm, font-normal
- Captions/Labels: text-xs, font-medium, uppercase tracking-wide

## Layout System

**Spacing Primitives**: Use Tailwind units of 2, 4, 6, 8, 12, 16, 20, 24
- Micro spacing (within components): 2, 4
- Component internal padding: 4, 6, 8
- Card/Section padding: 8, 12, 16
- Section gaps: 12, 16, 20, 24
- Page margins: 16, 20, 24

**Grid System**:
- Container: max-w-7xl with responsive padding (px-4 md:px-8 lg:px-12)
- Dashboard Layout: Two-column split (sidebar + main content) on desktop, stacked on mobile
- Card Grids: grid-cols-1 md:grid-cols-2 lg:grid-cols-3 for health metrics
- Form Layouts: max-w-2xl centered for data entry

**Responsive Breakpoints**:
- Mobile: Base styles, single column
- Tablet (md:): 2-column layouts where appropriate
- Desktop (lg:): Full multi-column dashboard, expanded sidebar

## Component Library

**Navigation**:
- Top Bar: Sticky header with family member selector (dropdown), app title, user avatar/settings
- Sidebar (Desktop): Vertical nav with icons + labels (Dashboard, Consultation, Health Data, Feedback History)
- Mobile Nav: Bottom tab bar with icons, active state highlighted with primary color

**Core UI Elements**:

*Buttons*:
- Primary: bg-primary text-white with subtle shadow, rounded-lg, px-6 py-3
- Secondary: border-2 border-primary text-primary bg-transparent
- Danger/Warning: Appropriate color with white text
- Ghost (on images): backdrop-blur-md bg-white/10 text-white border border-white/30

*Cards*:
- Elevated: bg-surface shadow-md rounded-xl p-6 with subtle border
- Interactive: Add hover:shadow-lg transition-shadow
- Health Metric Cards: Grid layout, large numeric display, label below, trend indicator (arrow up/down)

*Forms & Inputs*:
- Text Fields: border rounded-lg px-4 py-3, focus:ring-2 ring-primary
- Labels: text-sm font-medium mb-2 above inputs
- Dropdowns: Consistent with text fields, chevron icon
- Toggle Switches: Material Design style for boolean health settings
- Dark mode: Inputs with bg-surface and lighter borders

*Data Display*:
- Tables: Striped rows, sticky headers, monospace for numeric data
- Health Timeline: Vertical timeline with date markers, event cards
- Vitals Dashboard: Large numbers with units, color-coded status (green=good, amber=watch, red=concern)
- Progress Indicators: Linear progress bars for health goals

*AI Consultation Interface*:
- Chat Bubbles: User messages align right (primary color bg), AI responses align left (surface bg)
- Message metadata: Timestamp, disclaimer badge
- Input: Fixed bottom with text area, send button, auto-expand
- Typing Indicator: Animated dots in AI bubble
- Disclaimer Banner: Persistent subtle warning at top "This is not medical advice - consult a professional"

*Overlays*:
- Modals: Centered, max-w-2xl, backdrop blur
- Slide-over Panels: From right for detailed health data entry
- Tooltips: Small, rounded, dark bg with white text, arrow pointer

**Feedback System**:
- Inline Feedback: Thumbs up/down after AI responses
- Feedback Form: Modal with rating scale, text area, submit
- Success Indicators: Green checkmark with micro-animation

## Animations

**Minimal, Purposeful Motion**:
- Page Transitions: Subtle fade-in (200ms) on route changes
- Card Hover: Transform scale-[1.02] with shadow increase (150ms)
- Loading States: Skeleton screens with subtle shimmer animation
- Success Feedback: Brief scale bounce on save actions
- NO scroll-triggered animations or complex micro-interactions

## Images

**Hero Section**: 
- Large hero image showcasing wellness/health (doctor consultation, family health, modern medical tech)
- Image treatment: Soft overlay gradient (primary color at 60% opacity) to ensure text readability
- Placement: Top of dashboard/landing, 60vh height
- Alternative: Abstract health visualization or calming nature imagery if stock medical photos feel too generic

**Supporting Images**:
- Feature cards: Small icons (not photos) for different health categories
- User avatars: Circular, bordered, initials fallback
- Health data visualization: Charts and graphs, not decorative images
- Trust signals: Optional small badge/certification icons in footer

**Image Style**: Modern, clean, diverse representation, avoid overly clinical stock photos. Prefer illustrations or authentic photography with natural lighting.

## Accessibility & Dark Mode

- WCAG AA contrast ratios throughout (4.5:1 for normal text, 3:1 for large text)
- Form inputs must have visible focus states in both modes
- Dark mode: Consistent implementation across all components including modals, dropdowns, and form elements
- High contrast mode support: Ensure borders remain visible
- Screen reader labels for all interactive elements
- Keyboard navigation: Clear focus indicators, logical tab order

## Key Layout Sections

1. **Dashboard**: Hero with health summary stats, quick action cards, recent consultations preview
2. **AI Consultation**: Chat interface with conversation history, health context sidebar (collapsible)
3. **Health Data Manager**: Tabbed interface (Vitals, Medications, DNA, Physical Stats), form-based data entry
4. **Family Profiles**: Card grid with avatars, quick stats, manage members
5. **Feedback History**: Timeline view of past consultations with feedback ratings