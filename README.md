# Voucher Yield

Section 8 real estate investing, from basics to your first investment — and a marketplace where already-established investors get AI help solving portfolio problems.

Built for the [Hackyard](https://hackyard.tech) AI builders yard.

## What it does

**Learn & Launch** — a 5-stage curriculum (HCV basics → financing map → underwriting → HQS compliance → first-deal checklist) plus a **Finance Navigator** AI agent that takes a short quiz (credit score, cash on hand, income type, target market) and returns a personalized financing path recommendation.

**Fix & Scale** — a shared marketplace board where established investors publish real portfolio problems (vacancies, failed inspections, cash-flow drag, tenant issues). A **Deal Doctor** AI agent diagnoses each post and returns a concrete 3-step action plan.

See [`docs/DEMO_SCRIPT.md`](docs/DEMO_SCRIPT.md) for a 60-second demo video script, and [`docs/TESTIMONIAL.md`](docs/TESTIMONIAL.md) for an illustrative customer testimonial.

## Tech stack

- React 18 + Vite
- Tailwind CSS
- Recharts (charts), Lucide (icons)
- Claude (Anthropic API) powering both AI agents

## Running locally

```bash
npm install

# In one terminal — the AI agent proxy (keeps your API key server-side)
ANTHROPIC_API_KEY=sk-ant-... npm run server

# In another terminal — the frontend
npm run dev
```

Open the URL Vite prints (usually `http://localhost:5173`).

## Important notes on the two Claude-specific integrations

This project started life as a Claude.ai **Artifact**, which gives components two conveniences for free that don't exist in a normal browser:

1. **`window.storage`** — a real, shared key-value store, used here for the Fix & Scale marketplace board.
2. **Direct, keyless calls to `api.anthropic.com`** — used for the two AI agents.

Neither exists outside a Claude.ai Artifact, so this repo includes fallbacks:

- **Storage** falls back to `localStorage`, which is per-browser only. To make the board genuinely shared across visitors in production, replace the shim in `src/components/VoucherYield.jsx` with calls to a real database (Postgres, Supabase, Firebase, etc.) behind an API route.
- **AI calls** are routed through `/api/agent` instead of calling Anthropic directly from the browser — calling a third-party API with a real key from client-side code would expose that key to anyone who opens devtools. `server/agent-proxy-example.js` is a minimal Express server showing how to proxy the request server-side. Swap in your own hosting (Vercel/Netlify functions, a small Fly.io/Render service, etc.) for production.

## Deploying

Any static host works for the frontend (Vercel, Netlify, Cloudflare Pages). Deploy the proxy server (or an equivalent serverless function) alongside it, and set `VITE_AGENT_ENDPOINT` if it lives at a different URL than `/api/agent`.

## Disclaimer

Educational content only — not financial, tax, or legal advice. Both AI agents are prompted to include that reminder in their responses.
