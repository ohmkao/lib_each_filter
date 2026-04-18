# lib_each_filter

> Array[Hash] 分組過濾 mixin — 一次迴圈分類為 `{ category => { uniq_key => item } }` 或 `{ category => [items] }`。
> Array[Hash] grouping mixin — single-pass classification into `{ category => { uniq_key => item } }` or `{ category => [items] }`.

[中文](#中文) | [English](#english)

---

## 中文

`LibEachFilter` 把「一次迴圈遍歷 Array，分類到二級 Hash / Array」的常見需求包成 `each_filter` 方法。等同於 Ruby `group_by` + 後續 `map(&:to_h)` 轉換的組合，但 API 更直接、可選擇寫入實例變數。

### 安裝

本 gem 與 peer dependency 皆以 GitHub tag 安裝。在 `Gemfile` 加入：

```ruby
gem "lib_tool_var",     github: "ohmkao/lib_tool_var",     tag: "v1.0.0"
gem "lib_each_filter",  github: "ohmkao/lib_each_filter",  tag: "v1.0.0"
```

然後：

```bash
bundle install
```

**需要 ActiveSupport `>= 6.0`**。Rails 專案自動具備。

### 使用

```ruby
class UserClassifier
  include LibEachFilter
end

svc = UserClassifier.new

data = [
  { name: "aaa", locale: "TW" },
  { name: "bbb", locale: "TW" },
  { name: "ccc", locale: "JP" },
]
```

#### `mode: :hash`（預設）

block 回傳 `[category_key, uniq_key, item]`：

```ruby
svc.each_filter(data) do |item|
  [item[:locale], item[:name], item]
end
# => {
#      "TW" => { "aaa" => { name: "aaa", ... }, "bbb" => { name: "bbb", ... } },
#      "JP" => { "ccc" => { name: "ccc", ... } },
#    }
```

同一 `uniq_key` 後者覆蓋前者。

#### `mode: :array`

block 回傳 `[category_key, item]`：

```ruby
svc.each_filter(data, mode: :array) do |item|
  [item[:locale], item]
end
# => {
#      "TW" => [{ name: "aaa", ... }, { name: "bbb", ... }],
#      "JP" => [{ name: "ccc", ... }],
#    }
```

#### `set_inc_var:` 順便寫入實例變數

```ruby
svc.each_filter(data, set_inc_var: "user") do |item|
  [item[:locale], item[:name], item]
end

svc.instance_variable_get(:@user_TW)  # => { "aaa" => ..., "bbb" => ... }
svc.instance_variable_get(:@user_JP)  # => { "ccc" => ... }
```

### 開發

```bash
bundle install
bundle exec rspec
```

### 授權

[MIT License](LICENSE)

### 相關

本 gem 自 [Abyss Portal](https://github.com/ohmkao/abyss_portal) 專案的 `app/lib/` 系列通用模組抽出。

---

## English

`LibEachFilter` wraps the common "single-pass iteration → two-level Hash/Array grouping" use case as an `each_filter` method. Conceptually equivalent to `group_by` + follow-up `map(&:to_h)` transformation, but with a more direct API and optional instance-variable export.

### Installation

Install this gem and its peer dependency via GitHub tag. Add to `Gemfile`:

```ruby
gem "lib_tool_var",    github: "ohmkao/lib_tool_var",    tag: "v1.0.0"
gem "lib_each_filter", github: "ohmkao/lib_each_filter", tag: "v1.0.0"
```

```bash
bundle install
```

**Requires ActiveSupport `>= 6.0`**. Rails projects have it by default.

### Usage

```ruby
class UserClassifier
  include LibEachFilter
end

svc = UserClassifier.new

data = [
  { name: "aaa", locale: "TW" },
  { name: "bbb", locale: "TW" },
  { name: "ccc", locale: "JP" },
]
```

#### `mode: :hash` (default)

Block returns `[category_key, uniq_key, item]`:

```ruby
svc.each_filter(data) do |item|
  [item[:locale], item[:name], item]
end
# => {
#      "TW" => { "aaa" => { name: "aaa", ... }, "bbb" => { name: "bbb", ... } },
#      "JP" => { "ccc" => { name: "ccc", ... } },
#    }
```

Later items with the same `uniq_key` overwrite earlier ones.

#### `mode: :array`

Block returns `[category_key, item]`:

```ruby
svc.each_filter(data, mode: :array) do |item|
  [item[:locale], item]
end
# => {
#      "TW" => [{ name: "aaa", ... }, { name: "bbb", ... }],
#      "JP" => [{ name: "ccc", ... }],
#    }
```

#### `set_inc_var:` also writes instance variables

```ruby
svc.each_filter(data, set_inc_var: "user") do |item|
  [item[:locale], item[:name], item]
end

svc.instance_variable_get(:@user_TW)  # => { "aaa" => ..., "bbb" => ... }
svc.instance_variable_get(:@user_JP)  # => { "ccc" => ... }
```

### Development

```bash
bundle install
bundle exec rspec
```

### License

[MIT License](LICENSE)

### Origin

Extracted from the shared utility modules under `app/lib/` in the [Abyss Portal](https://github.com/ohmkao/abyss_portal) project.
