ENV['ENV'] ||= 'dev'

require 'bundler/setup'

ROOT = File.expand_path(__dir__)

require "#{ROOT}/config/environment"
require "#{ROOT}/config/storage"
