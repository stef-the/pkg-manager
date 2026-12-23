import js from '@eslint/js';
import ts from 'typescript-eslint';
import svelte from 'eslint-plugin-svelte';
import globals from 'globals';

// Starting bar (see CONSTRAINTS.md): zero lint errors today. Rules that the
// current code base does not yet satisfy are listed as "warn" and ratcheted
// down by issues in the backlog, not silenced.
export default ts.config(
	{ ignores: ['build/', '.svelte-kit/', 'node_modules/', 'src-tauri/', 'playwright-report/', 'test-results/', 'coverage/'] },
	js.configs.recommended,
	...ts.configs.recommended,
	...svelte.configs.recommended,
	{
		languageOptions: { globals: { ...globals.browser, ...globals.node } }
	},
	{
		files: ['**/*.svelte', '**/*.svelte.ts'],
		languageOptions: { parserOptions: { parser: ts.parser } }
	},
	{
		// Existing violations (118 on 2026-12-23). Warnings may not increase:
		// `npm run lint` passes --max-warnings with that count (package.json), and each fix lowers it.
		rules: {
			'@typescript-eslint/no-unused-vars': 'warn',
			'svelte/require-each-key': 'warn',
			'svelte/prefer-svelte-reactivity': 'warn',
			'svelte/no-navigation-without-resolve': 'warn',
			'no-empty': 'warn',
			'prefer-const': 'warn'
		}
	}
);
