# frozen_string_literal: true

require "spec_helper"

# =============================================
# 測試用類別
# =============================================
module LibEachFilterSpec
  class FilterService
    include LibEachFilter
  end
end

RSpec.describe LibEachFilter do
  let(:service) { LibEachFilterSpec::FilterService.new }

  let(:data) do
    [
      { name: "aaa", age: 10, locale: "TW" },
      { name: "bbb", age: 20, locale: "TW" },
      { name: "ccc", age: 30, locale: "JP" },
      { name: "ddd", age: 40, locale: "JP" },
      { name: "eee", age: 50, locale: "US" },
    ]
  end

  # =============================================
  # mode: :hash（預設）
  # =============================================
  describe "mode: :hash（預設）" do
    it "依 category_key 分組，uniq_key 對應 item" do
      result = service.each_filter(data) do |item|
        [item[:locale], item[:name], item]
      end

      expect(result.keys).to match_array(%w[TW JP US])
      expect(result["TW"]["aaa"]).to eq({ name: "aaa", age: 10, locale: "TW" })
      expect(result["TW"]["bbb"]).to eq({ name: "bbb", age: 20, locale: "TW" })
      expect(result["JP"].keys).to match_array(%w[ccc ddd])
      expect(result["US"]["eee"]).to eq({ name: "eee", age: 50, locale: "US" })
    end

    it "同一 uniq_key 後者覆蓋前者" do
      dup_data = [
        { name: "aaa", age: 10, locale: "TW" },
        { name: "aaa", age: 99, locale: "TW" }, # 重複 name
      ]
      result = service.each_filter(dup_data) do |item|
        [item[:locale], item[:name], item]
      end

      expect(result["TW"]["aaa"][:age]).to eq(99)
    end
  end

  # =============================================
  # mode: :array
  # =============================================
  describe "mode: :array" do
    it "依 category_key 分組，item 放入 Array" do
      result = service.each_filter(data, mode: :array) do |item|
        [item[:locale], item]
      end

      expect(result.keys).to match_array(%w[TW JP US])
      expect(result["TW"].length).to eq(2)
      expect(result["JP"].length).to eq(2)
      expect(result["US"].length).to eq(1)
      expect(result["TW"].first[:name]).to eq("aaa")
    end
  end

  # =============================================
  # set_inc_var — 設定實例變數
  # =============================================
  describe "set_inc_var" do
    it "產生 @prefix_category 實例變數" do
      service.each_filter(data, set_inc_var: "user") do |item|
        [item[:locale], item[:name], item]
      end

      tw = service.instance_variable_get(:@user_TW)
      jp = service.instance_variable_get(:@user_JP)
      us = service.instance_variable_get(:@user_US)

      expect(tw).to be_a(Hash)
      expect(tw["aaa"][:age]).to eq(10)
      expect(jp.keys).to match_array(%w[ccc ddd])
      expect(us["eee"][:locale]).to eq("US")
    end

    it "同時回傳完整結果 Hash" do
      result = service.each_filter(data, set_inc_var: "loc") do |item|
        [item[:locale], item[:name], item]
      end

      expect(result).to be_a(Hash)
      expect(result.keys).to match_array(%w[TW JP US])
    end
  end

  # =============================================
  # 無 set_inc_var
  # =============================================
  describe "無 set_inc_var" do
    it "不設定實例變數，只回傳結果" do
      result = service.each_filter(data) do |item|
        [item[:locale], item[:name], item]
      end

      vars = service.instance_variables.select { |v| v.to_s =~ /@(user_|loc_)/ }
      expect(vars).to be_empty
      expect(result).to be_a(Hash)
    end
  end

  # =============================================
  # 空陣列
  # =============================================
  describe "空陣列" do
    it "回傳空 Hash" do
      result = service.each_filter([]) do |item|
        [item[:locale], item[:name], item]
      end

      expect(result).to eq({})
    end
  end
end
