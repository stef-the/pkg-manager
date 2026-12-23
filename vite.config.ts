import tailwindcss from '@tailwindcss/vite';
import { sveltekit } from '@sveltejs/kit/vite';
import { defineConfig } from 'vitest/config';

export default defineConfig({
	plugins: [tailwindcss(), sveltekit()],
	test: {
		include: ['src/**/*.{test,spec}.{js,ts}'],
		environment: 'jsdom',
		globals: true,
		setupFiles: ['src/lib/test-setup.ts'],
		coverage: {
			provider: 'v8',
			include: ['src/**/*.ts'],
			exclude: ['src/**/*.test.ts', 'src/app.d.ts'],
			reporter: ['text', 'json-summary'],
			// Floor = measured value on 2026-12-23 (17.12 / 9.03 / 19.42 / 17.65), rounded down.
			// Raise it as tests land; never lower it. See CONSTRAINTS.md.
			thresholds: { statements: 17, branches: 9, functions: 19, lines: 17 }
		}
	}
});
