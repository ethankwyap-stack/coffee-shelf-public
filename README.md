# Coffee Shelf

**A tracker for every bag of coffee I own: how fresh it is, how much is left, and what it tasted like. One tap logs a brew. Family can look, strangers can't.**

![JavaScript](https://img.shields.io/badge/vanilla-JavaScript-F7DF1E?logo=javascript&logoColor=black)
![No build step](https://img.shields.io/badge/build%20step-none-2ea44f)
![Hosted on Vercel](https://img.shields.io/badge/hosted-Vercel-000000?logo=vercel)
![Cost](https://img.shields.io/badge/hosting-%240-success)
![Checks](https://img.shields.io/badge/browser%20checks-21%20passing-brightgreen)

![Coffee Shelf: cards for each bag with a freshness bar, grams left and a one-tap brew button](docs/shelf.png)

<p align="center"><sub>Every bag, roaster and rating in these screenshots is made up.</sub></p>

## Why I built it

I buy a lot of specialty coffee. Beans taste best in a short window after roasting, and I kept losing track of which bag was in that window and how many brews were left in it. I wanted one screen that answers "what should I drink today?"

## What it does

| | |
|---|---|
| **Freshness bar** | Counts days since roast and labels each bag: resting (under 4 days), peak (4 to 21), fading (22 to 45), stale. |
| **One-tap brew** | The ☕ button takes one dose (18 g by default) off the bag, saves right away, and offers **Undo** for 5 seconds. |
| **Grams and brews left** | Each card shows what's left and how many brews that makes. At zero, the bag marks itself finished. |
| **Shelf stats** | Bags open, coffee left, money spent, most-bought roaster, average rating. |
| **Search and sort** | By freshness, rating, brand, or any word in your notes. |
| **Photos** | Shrunk to 700 px in the browser before saving, so the whole shelf stays one small file. |
| **Private sharing** | Two secret links: mine can edit, my family's can only look. |

<p align="center">
  <img src="docs/bag.png" alt="One bag: origin, process, roast date, price per 10 g, tasting notes" width="66%">
  <img src="docs/phone.png" alt="The shelf on a phone" width="30%">
</p>

## What I learned: don't lose the data

The app is small. Keeping the data safe was the hard part, and I rebuilt that part after the first version:

- **The screen never lies.** If a save fails, it retries once, then puts the old number back and shows a red "NOT SAVED" message.
- **It can't wipe itself.** The server refuses to replace a full shelf with an empty one.
- **Every save keeps a copy.** The last 10 versions are stored as backups.
- **The edit key stays out of the address bar.** It is read once and removed, so a screenshot can't leak it.
- **The server checks the key, not the page.** A read-only link gets a 403 (refused) even if someone un-hides the Edit button.

Known limit, on purpose: if two devices edit at the same second, the last save wins. That is fine for one owner.

## How it works

```mermaid
flowchart LR
    A[index.html<br>the whole app] -- "GET / PUT + key" --> B[api/bags.js<br>one serverless function]
    B -- "wrong key" --> X[401 / 403]
    B --> C[(Private Vercel Blob<br>bags.json + last 10 copies)]
```

One HTML file, one serverless function, one JSON file. No framework and no database.

## Run it

```bash
git clone https://github.com/ethankwyap-stack/coffee-shelf-public.git
cd coffee-shelf-public
node server.js        # → http://localhost:4703/?k=dev
```

It starts with six made-up bags. The local version needs Node and nothing else.

**Tests** drive the real page in headless Chrome (macOS): `npm ci`, then

```bash
bash tests/run.sh test-brew-tracking.js   # brew button, dose math, undo
bash tests/run.sh test-save-safety.js     # failed saves, key handling
```

My own shelf runs on Vercel behind a private key, so there is no public demo link.

## How I built it

I designed what it does, chose how sharing and safety should work, and use it for my own coffee. I wrote the code with [Claude Code](https://claude.com/claude-code) as my pair programmer.

---

Built by **Ethan Yap** · UC Davis · [LinkedIn](https://www.linkedin.com/in/ethan-yap-827a45346/)
