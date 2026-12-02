-- The prebuilt markdown-preview binary fails on macOS 27 (E903, error -88).
-- Use node instead: install deps without touching tracked files, and drop the binary
-- so mkdp#rpc#start_server falls back to `node app/index.js`.
return {
  {
    "iamcco/markdown-preview.nvim",
    build = "cd app && yarn install --frozen-lockfile && rm -f bin/markdown-preview-macos-arm64",
  },
}
