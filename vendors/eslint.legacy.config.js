// Saved legacy flat-config template. Copy to eslint.config.js when using it.

import { defineConfig } from 'eslint/config'
// import eslintPrettierConfig from 'eslint-config-prettier/flat'
// import tailwind from 'eslint-plugin-tailwindcss'

export default defineConfig([
  // ...tailwind.configs['flat/recommended'],
  // eslintPrettierConfig,
  {
    rules: {
      semi: 'error',
    },
  },
])
