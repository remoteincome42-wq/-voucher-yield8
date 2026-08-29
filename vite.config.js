import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
  plugins: [react()],
  server: {
    proxy: {
      // Forwards browser calls to /api/agent -> your local proxy server (see server/agent-proxy-example.js)
      "/api": "http://localhost:8787",
    },
  },
});
