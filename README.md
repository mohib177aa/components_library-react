## React Component Library (Buttons, Cards, Modals)

Lightweight, typed React UI primitives: `Button`, `Card`, and `Modal`, built with TypeScript and bundled with `tsup`.

### Repository

- GitHub: <REPLACE_WITH_YOUR_REPO_URL>

### Project Description

- **Button**: Variants (primary, secondary, ghost, danger) and sizes (sm, md, lg), optional left/right icons, loading state.
- **Card**: Simple container with header/body/footer sections.
- **Modal**: Accessible dialog with portal rendering, ESC/backdrop close options, and `heading` slot.

### Installation

Install the library and ensure peer dependencies are present.

```bash
npm i react-component-library
# or
yarn add react-component-library
# or
pnpm add react-component-library
```

Peer dependencies:
- react >= 18
- react-dom >= 18

### Usage Guidelines

1) Include the CSS once in your app entry (or map your design tokens to the same class names):

```tsx
import 'react-component-library/dist/styles.css';
```

2) Import and use the components:

```tsx
import * as React from 'react';
import { Button, Card, Modal } from 'react-component-library';

export function App() {
  const [open, setOpen] = React.useState(false);
  return (
    <div style={{ padding: 24 }}>
      <Card header="Header" footer="Footer">
        Content
      </Card>

      <div style={{ display: 'flex', gap: 8, marginTop: 12 }}>
        <Button>Primary</Button>
        <Button variant="secondary">Secondary</Button>
        <Button variant="ghost">Ghost</Button>
        <Button variant="danger">Danger</Button>
        <Button size="sm">Small</Button>
        <Button size="lg">Large</Button>
      </div>

      <Button style={{ marginTop: 12 }} onClick={() => setOpen(true)}>
        Open modal
      </Button>
      <Modal isOpen={open} onClose={() => setOpen(false)} heading="Example modal">
        Hello modal
      </Modal>
    </div>
  );
}
```

Props overview:
- Button: `variant`, `size`, `isLoading`, `leftIcon`, `rightIcon`, plus native button props
- Card: `header`, `children`, `footer`, plus native div props
- Modal: `isOpen`, `onClose`, `heading`, `closeOnEsc`, `closeOnBackdrop`, plus native div props

### Development / Running Locally

This repo includes a Vite playground. You can use the provided batch file on Windows:

```bat
run.bat
```

Or manually:

```bash
npm run build
cd playground
npm i
npm run dev
```

Open `http://localhost:5173` in your browser.

### Build

```bash
npm run build
```

Outputs ESM, CJS, and type declarations in `dist/`, and copies `styles.css`.

### Publishing (optional)

```bash
npm login
npm publish --access public
```




