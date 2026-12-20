# jsontype

Paste JSON. Get TypeScript types out.

**Live:** https://jsontype.onrender.com

APIs return JSON; TypeScript wants interfaces. Writing them by hand from a sample payload is slow and error-prone — miss a nested field, mistype a union, and the type lies to you from then on. jsontype reads the payload and writes the types that match it.

## Try it

Paste any JSON object and convert. Worth testing:

- A real API response — nested objects and arrays included
- A payload with mixed types in an array — watch the union form
- A payload with `null` fields — see them typed honestly instead of guessed

## What it does

- Infers interfaces from objects, including nested ones
- Handles arrays, unions, and nullable fields
- Produces copy-ready TypeScript you can drop into a project

## How it works

One Bun process serves the page and does the conversion. Conversion does not store your JSON. Only Save & share stores the JSON and generated types so the share link works.

## Run it yourself

```bash
bun server.ts
# → http://localhost:3000
```

Requires [Bun](https://bun.sh). No dependencies to install.

## Limits, stated plainly

- Types are inferred from the sample you paste. A field that's always present in your sample but optional in reality will come out required — the sample is the evidence.
- Very large payloads may be slow; this is a paste-and-convert tool, not a pipeline.

## The series

jsontype is one of a set of tiny utilities — small tools, one job each:

- [metapreview](https://metapreview.onrender.com) — see how a link looks when shared, and which tags are missing
- jsontype — JSON in, TypeScript types out
- [redirectrace](https://redirectrace.onrender.com) — where a URL actually goes before it lands

More at [ziola.dev](https://ziola.dev).
