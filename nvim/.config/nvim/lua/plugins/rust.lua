return {
  {
    "mrcjkb/rustaceanvim",
    version = "^5",
    ft = "rust",
    -- Übernimmt rust_analyzer automatisch, kein setup() nötig
  },
  {
    "saecki/crates.nvim",
    event = "BufRead Cargo.toml",
    config = true,
  },
}
