---
name: unslop-ui
description: Cut AI tells from user interfaces, such as unmotivated motion, monospace eyebrows, fake status badges, purple gradients, nested cards, emoji icons, marketing copy, and implementation details leaking into the UI. Use when building, changing or reviewing UI (components, pages, styling, UI copy), and as a pass on any diff that touches UI.
---

# Unslop UI

Every visual choice must orient the user, communicate state, or reduce friction. A choice that only shows the author could make it is unmotivated. Cut it.

Film has the same rule. A camera move that follows nothing important is the director showing off. A glow, a pulse, a gradient border or an eyebrow that marks nothing important is the same thing in a UI.

The repo's design system, tokens and instruction files outrank this skill. Where they set a color, font, component or pattern, use it.

## Process

1. List every visible element and string the change adds or touches.
2. For each one, ask what it tells the user or which action it helps them take. If the answer is "it looked too plain without it", it is a smell.
3. Check the list against the smells below and fix each hit.
4. Run the UI copy through the **unslop** skill.

## Smells

Smell numbers are stable ids that other skills cite. A removed smell leaves a gap.

1. **Monospace eyebrows.** A tiny uppercase, letter-spaced, monospace label above a heading or card: `01 — CONFIGURATION // ACTIVE`, `// SYSTEM STATUS: OPTIMAL`. Delete it. A heading that names the section needs nothing above it. Monospace is for real terminal output, code, IDs and serial numbers.
2. **Context leakage.** The UI explains its build, architecture or the brief it was written from: "Built with Hugo", "Processed locally in your browser" on an internal tool, "One campus. One app." from the client brief, "Real services, no mocks" in test names. It also covers server state shown instead of the user's state ("Your upload is in the queue", "Not processed yet") and database fields turned into labels (`Save 3 contacts as known people` from `relation: known`). Keep the instructions you were given apart from what the user reads. Read each string as the user and delete what doesn't serve their task.
3. **Fake telemetry.** Pulsing dots, `LIVE`, `SYNCED`, `VERIFIED`, `SYSTEM READY` or `ACTIVE` on a state that is normal and permanent. Show a badge only for an exceptional or changing state, such as `Disconnected`, `Error` or `Syncing, 3 left`. Animate it only while a background process is running.
4. **Purple and aurora defaults.** An unprompted indigo or violet primary (`#6366f1`, `#8b5cf6`), 135° gradients, blurred gradient blobs, glassmorphism. Use neutrals with one deliberate accent from the product's palette. Use a flat color where a gradient adds nothing.
5. **Card nesting.** Everything wrapped in `border rounded-xl p-4 shadow-sm`, cards inside cards, identical cards in an auto-fit grid, pill tabs or notches sticking out of a card edge. Separate content with spacing, dividers and type scale. Give the primary workspace most of the space and keep secondary details compact.
6. **Emoji and icon decoration.** `🚀 Fast`, `✨ Smart`, `💡 Tip` in headings, buttons and navigation. No emoji in controls or headings. Use the project's icon set, one weight, and only where the icon makes the item easier to recognise.
7. **Marketing copy.** Elevate, supercharge, unleash, streamline, empower, unlock, transform, seamless, intuitive. "It's not just a dashboard, it's your command center." Welcome screens with several slogans. Write the literal task: "Assign bugs, track progress, and ship updates", or just the heading "Open tasks".
8. **Copy that repeats the control.** A hint beside a button that restates the button ("Add a reference to something whose value you know" next to `Add a reference`). A disabled button labelled with an instruction (`Select items to import`). Name the button precisely (`Add a known value`) and drop the hint. A disabled button keeps its action label, and the reason it is disabled appears only when the user needs it.
9. **Unmotivated motion.** Scroll parallax, entrance animations on static content, hover lifts on things that aren't clickable, looping shimmer. Animate only a state change or a transition the user caused.
10. **The tasteful-AI over-correction.** Avoiding the purple default by reaching for the next average: oatmeal or cream background (`#FBF9F5`), an editorial serif (Fraunces, Playfair, Cormorant) with JetBrains Mono, terracotta or sage accents, `//` on headings. Match the design to the product's domain and existing design language. An inventory tracker should not look like an apothecary catalogue.

## Check before shipping

| Check | Pass | Fail |
|---|---|---|
| Motivation | Every animation, gradient and border marks state or hierarchy | "It looked too plain without it" |
| Labels | Monospace only for real output, code and IDs | `01 // OVERVIEW` above a heading |
| Status | Badges only for non-default or changing states | Pulsing dot on a static page |
| Copy subject | The user's task | The tech stack, the brief, the server's internal state |
| Copy voice | Plain nouns and verbs | Elevate, unleash, seamless |
| Containers | Spacing and type carry the layout | A grid of identical bordered cards |
| Icons | One icon set, each icon means something | Emoji in headings and buttons |

When unsure about a flourish, delete it.
