# Contributing to SignSteps

SignSteps is sign-first English vocabulary practice for Deaf and hard-of-hearing children, built on SignSpeak's in-browser ASL fingerspelling recognizer. Contributions that improve accessibility, recognition quality, or teacher tooling are especially welcome.

## Development setup

```bash
npm install
npm run dev        # Vite dev server
```

Copy `.env.example` to `.env` if you need local environment values. Never commit a real `.env`.

## Checks before opening a PR

```bash
npm run lint       # oxlint
npm test           # node --test tools/signsteps.test.ts
npm run golden     # golden-file check for the recognizer tools
npm run build      # tsc -b && vite build
```

Run `npm run format` (Prettier) on files you touch.

## Accessibility ground rules

- **Zero sound dependency:** nothing essential may be conveyed by audio alone.
- **No countdowns or time pressure** in child-facing flows.
- **Privacy:** webcam video stays on the child's device; do not add uploads or analytics that capture video/frames.
- Language scope is ASL fingerspelling today; do not claim ISL support without a trained ISL model and Deaf-educator review.

## Pull requests

- One logical change per PR, with a clear description of what changed and why.
- Note any manual testing (browser, webcam, model files) in the PR description.
- Keep model/binary changes separate from code changes where possible.
