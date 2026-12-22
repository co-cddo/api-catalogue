# If you do not have OpenSSL installed, change
# the following line to use 'http://'
source "https://rubygems.org"

gem "rake"

# For faster file watcher updates on Windows:
gem "wdm", "~> 0.1.0", platforms: %i[mswin mingw]

# Windows does not come with time zone data
gem "tzinfo-data", platforms: %i[mswin mingw jruby]

# For data attributes
gem "activemodel"

group :test do
  gem "factory_bot"
  gem "rspec"
  gem "webmock"
end

group :development do
  gem "rubocop-govuk"
end

group :development, :test do
  gem "pry"
end

# From tech-docs-gem - to be revised
gem "activesupport"
gem "base64"
gem "csv"
gem "logger"
gem "middleman", "~> 4.5"
gem "middleman-autoprefixer"
gem "middleman-compass"
gem "middleman-livereload"
gem "middleman-search-gds"
gem "middleman-sprockets"
gem "mutex_m"
gem "net-http"
gem "redcarpet"
gem "sass"
gem "singleton"
gem "sprockets"
gem "uglifier"

gem "builder", "~> 3.3"
gem "html-proofer"
