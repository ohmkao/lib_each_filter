# frozen_string_literal: true

require_relative "lib/lib_each_filter/version"

Gem::Specification.new do |spec|
  spec.name = "lib_each_filter"
  spec.version = LibEachFilter::VERSION
  spec.authors = ["Ohm Kao"]
  spec.email = ["ohm.kao@gmail.com"]

  spec.summary = "Array[Hash] 分組過濾 mixin — 一次迴圈分類為 Hash{category => Hash{uniq_key => item}}"
  spec.description = <<~DESC
    LibEachFilter 為「把 Array[Hash] 依 category_key 分組，並可選擇以
    uniq_key 作為二級索引」的共通需求提供 each_filter 方法。支援
    mode: :hash（category → uniq_key → item）或 mode: :array（category → [items]）；
    可透過 set_inc_var 額外把結果寫入 @prefix_category 實例變數。
  DESC
  spec.homepage = "https://github.com/ohmkao/lib_each_filter"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir[
    "lib/**/*",
    "README.md",
    "LICENSE",
    "CHANGELOG.md"
  ]
  spec.require_paths = ["lib"]

  # Runtime 依賴
  spec.add_dependency "activesupport", ">= 6.0"

  # Peer dependency：lib_tool_var 需由使用者在 Gemfile 直接加上
  # （github tag 來源的 gem 無法在 gemspec 中聲明依賴，詳見 README）

  spec.add_development_dependency "rspec", "~> 3.13"
end
