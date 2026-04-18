# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-04-19

### Added
- `each_filter(data_arr, set_inc_var: nil, mode: :hash) { |item| ... }` — Array 分組過濾
  - `mode: :hash`（預設）：block 回傳 `[category_key, uniq_key, item]` → `{ category => { uniq_key => item } }`
  - `mode: :array`：block 回傳 `[category_key, item]` → `{ category => [items] }`
  - `set_inc_var:` 可選，指定前綴後自動把結果寫入 `@prefix_category` 實例變數
- RSpec 測試覆蓋（7 examples）

### Dependencies
- **Runtime**：`activesupport >= 6.0`（`Object#try` / `Object#blank?`）
- **Peer dependency**（需使用者在 Gemfile 直接 github 安裝）：
  - [`lib_tool_var`](https://github.com/ohmkao/lib_tool_var) v1.0.0+（於 include 時自動帶入，提供 `build_variable_set`）

### Notes
- 本 gem 自 Abyss Portal 專案 `app/lib/lib_each_filter.rb` v1（2023-08-29）抽出
- 原實作零程式碼調整
