# frozen_string_literal: true

require "active_support/core_ext/object/blank"
require "active_support/core_ext/object/try"

# Peer dependencies: see README "Installation"
begin
  require "lib_tool_var"
rescue LoadError
  raise LoadError,
        "lib_each_filter requires lib_tool_var. " \
          "See README Installation section for required Gemfile entries."
end

require_relative "lib_each_filter/version"

# ===-===-===-------------------------------------===-===-===
# ===-=== Summary & Description ===-===
# Name:
#   LibEachFilter
# Description:
#   用來過 對 Array{Hash} 或是 Array{Array} 的資料進行『過濾』，
#   過濾後 單筆資料只會存在一個位置
#
# ===-=== Setup & Use ===-===
# Setup:
#   include LibEachFilter
#
# Use:
#   @data = [{...}, {...}, ...]
#   each_filter(@data, set_inc_var: "loc") do |item|
#     [item[:locale], item[:name], item] #// [category_key, item_uniq_key, item]
#   end
#
# ===-=== Example ===-===
# Example:
#   class Example01
#     include LibEachFilter
#
#     def initialize
#       @data = [
#         { name: 'aaa', age: 10, locale: 'TW' },
#         { name: 'bbb', age: 20, locale: 'TW' },
#         { name: 'ccc', age: 30, locale: 'TW' },
#         { name: 'fff', age: 60, locale: 'JP' },
#         { name: 'hhh', age: 80, locale: 'US' },
#       ]
#     end
#
#     def perform
#       each_filter(@data, set_inc_var: "user") do |item|
#         [item[:locale], item[:name], item]
#       end
#       # @user_TW / @user_JP / @user_US 分別被設定為分組 Hash
#     end
#   end
#
# ===-===-===-------------------------------------===-===-===
module LibEachFilter
  def self.included(base)
    base.include(LibToolVar)
    base.extend(EachFilterMethods)
    base.include(EachFilterMethods)
  end

  module EachFilterMethods
    def each_filter(data_arr = [], set_inc_var: nil, mode: :hash, &_block)
      init_df_ =
        if mode == :hash
          Hash.new { |h, k| h[k] = {} }.dup
        elsif mode == :array
          Hash.new { |h, k| h[k] = [] }.dup
        end

      filter_ =
        data_arr.each_with_object(init_df_) do |item, hah|
          if mode == :hash
            key, uniq_key, raw = yield(item)
            hah[key][uniq_key] = raw
          elsif mode == :array
            key, raw = yield(item)
            hah[key] << raw
          end
        end

      return filter_ if set_inc_var.blank?

      # 如果要使用 set_inc_var 來設定實例變數，則需要 include LibToolVar
      try(:build_variable_set, filter_, prefix: set_inc_var) || warn(">>> WARN: Use LibToolVar Need Object initialize")
      filter_
    end
  end
end
