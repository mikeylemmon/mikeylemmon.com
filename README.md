This is a [Next.js](https://nextjs.org/) project bootstrapped with [`create-next-app`](https://github.com/vercel/next.js/tree/canary/packages/create-next-app).

## Getting Started

First, run the development server:

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.

You can start editing the page by modifying `app/page.tsx`. The page auto-updates as you edit the file.

This project uses [`next/font`](https://nextjs.org/docs/basic-features/font-optimization) to automatically optimize and load Inter, a custom Google Font.

## Pond 1 (`/currents`)

`public/currents/` is a static export from the Alef repo. Do not edit it by hand. `next.config.js` serves it at `/currents`; that path is baked into the export, so changing it means a re-export.

To update the page:

1. To change the show, rebake it in the Alef repo and commit the result there:

   ```bash
   pnpm exec tsx bin/bakeShow.ts --from <user docs dir> --library pond --out apps/native/assets/currents/baked/pond.json
   ```

2. Export and copy, from this repo (the Alef checkout needs `pnpm install` first):

   ```bash
   scripts/syncPond.sh <alef checkout>
   ```

3. Commit `public/currents/`. Each export adds its changed files to this repo's history.

## Learn More

To learn more about Next.js, take a look at the following resources:

- [Next.js Documentation](https://nextjs.org/docs) - learn about Next.js features and API.
- [Learn Next.js](https://nextjs.org/learn) - an interactive Next.js tutorial.

You can check out [the Next.js GitHub repository](https://github.com/vercel/next.js/) - your feedback and contributions are welcome!

## Deploy on Vercel

The easiest way to deploy your Next.js app is to use the [Vercel Platform](https://vercel.com/new?utm_medium=default-template&filter=next.js&utm_source=create-next-app&utm_campaign=create-next-app-readme) from the creators of Next.js.

Check out our [Next.js deployment documentation](https://nextjs.org/docs/deployment) for more details.
