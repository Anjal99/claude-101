# Claude from Zero

A free 3-course starter path for new Claude users, written as a single branded HTML page. The funnel sends readers to the **Claude Co-work Bootcamp** at [aetheraiconsulting.org/bootcamp](https://www.aetheraiconsulting.org/bootcamp).

## What's in here

```
.
├── index.html              ← the article (deployed root)
├── claude-from-zero.html   ← duplicate kept for download links
├── package.json            ← `serve` static host
├── railway.json            ← Railway deploy config
├── .gitignore
└── README.md
```

## Local preview

```bash
npm install
npm start
# open http://localhost:3000
```

Or open `index.html` directly in a browser — it's fully self-contained (no build step, no external assets).

## Deploy to Railway

1. Push this folder to a new GitHub repo (instructions below).
2. Go to [railway.app](https://railway.app) → **New Project** → **Deploy from GitHub repo**.
3. Pick the repo. Railway auto-detects `package.json` and runs `npm start`.
4. (Optional) Settings → **Generate Domain** to get a `.up.railway.app` URL, or **Custom Domain** to point your own.

### First-time GitHub push

If this folder isn't on GitHub yet:

```bash
# from inside this folder
git init
git add .
git commit -m "Initial commit: Claude from Zero v1"

# create an empty repo on github.com, then:
git remote add origin https://github.com/<your-username>/claude-from-zero.git
git branch -M main
git push -u origin main
```

After that, any `git push` will trigger a Railway redeploy.

## Editing the article

It's all one HTML file (`index.html`). Open it in any editor. The styling sits in a `<style>` block at the top; the content sits in `<section>` blocks below. Diagrams are inline `<svg>` — search for `<!-- Diagram:` to find each one.

## Credits

Written and deployed by [Anjal Parikh](https://www.linkedin.com/in/anjal-parikh/). Not affiliated with Anthropic — an independent learning resource pointing to the official docs at [docs.claude.com](https://docs.claude.com).
