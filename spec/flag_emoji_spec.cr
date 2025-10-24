require "./spec_helper"

describe FlagEmoji do
  describe ".from_country_code" do
    it "returns the correct flag emoji for valid country codes" do
      FlagEmoji.from_country_code("US").should eq("🇺🇸")
      FlagEmoji.from_country_code("GB").should eq("🇬🇧")
      FlagEmoji.from_country_code("JP").should eq("🇯🇵")
      FlagEmoji.from_country_code("fr").should eq("🇫🇷")
    end

    it "returns an empty string for invalid country codes" do
      FlagEmoji.from_country_code("U").should eq("")
      FlagEmoji.from_country_code("USA").should eq("")
      FlagEmoji.from_country_code("12").should eq("")
      FlagEmoji.from_country_code("").should eq("")
    end
  end
end
