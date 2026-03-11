# vi-jsx-preview

Small Vite app for previewing React `.jsx` components in the browser.

## Start

```bash
cd "/Users/markmaggitti/Documents/Claude/01 Visual Intelligence Ontology/vi-jsx-preview"
npm run dev
```

Open the local URL printed in the terminal, usually `http://localhost:5173`.

## Load Files

Add any preview component to `src/previews/`.

Requirements:
- The file must be a `.jsx` file.
- It must `export default` a React component.

The app will list available files in the browser picker. You can also open a specific one with `?view=FileName`.
