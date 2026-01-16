# Congo Tree-Shaking Tests

Test site for verifying CSS tree-shaking with [Congo](https://github.com/jpanther/congo) theme's Tailwind v4 branch.

## Quick Test (single command)

```bash
./test.sh
```

## Manual Test

```bash
hugo && ./verify.sh
```

## Expected Results

| Page | Expected CSS |
|------|--------------|
| baseline/ | Minimal CSS, no .chroma/.toc/.icon |
| with-code/ | .chroma styles present |
| with-toc/ | .toc styles present |
| with-icons/ | .icon styles present |

## Updating Theme

```bash
git submodule update --remote
```
