module FlagEmoji
  VERSION = {{ `shards version #{__DIR__}`.chomp.stringify }}

  def self.from_country_code(country_code : String) : String
    country_code = country_code.upcase

    offset = 127397
    country_code_re = /^[A-Z]{2}$/

    if country_code_re.match(country_code)
      country_code.codepoints.map(&.+ offset).join(&.chr)
    else
      ""
    end
  end
end
