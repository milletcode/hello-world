import { defineConfig } from 'vite'
import { svelte } from '@sveltejs/vite-plugin-svelte'
import tailwindcss from '@tailwindcss/vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [tailwindcss(), svelte()],
  server: {
    host: '0.0.0.0',
    port: 8080,
    // 端口被占用时直接报错，而不是静默换端口
    strictPort: true,
    // *.milletcode.cn / *.milletcode.com
    // （Vite 中前导点表示允许该域名及其所有子域名）
    allowedHosts: ['.milletcode.cn', '.milletcode.com'],
  },
})
