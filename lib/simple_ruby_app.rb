# frozen_string_literal: true

require_relative 'simple_ruby_app/version'
require 'uri'
require 'net/http'
require 'bundler'
require 'redis'
include SimpleRubyApp

# Bundler.require
# require 'faye'

## redis_type    |     ruby
##   hash       ==>    hgetall
##   set
module SimpleRubyApp
  class Test
    def initialize
      # puts '__init__'
    end

    def self.run
      # puts 'This is a static method.'
      redis = Redis.new(host: '10.0.1.2')
      redis.set('test', 'eee')
      redis.keys.each do |item|
        resault = ''
        case redis.type(item.to_s)
        when 'hash'
          resault = redis.hgetall(item.to_s)
        when 'set'
          resault = redis.smembers(item.to_s)
        when 'list'
          resault = redis.lrange(item.to_s, 0, -1)
        when 'string'
          resault = redis.get(item.to_s)
        end
        puts "********* #{item} ==> #{redis.type(item.to_s)}******************"
        puts resault
      end
    end
  end
end

Test.run
# class ServerAuth
#   def incomin(_message, _callback)
#     puts 'incoming'
#   end

#   def outgoing(_message, _callback)
#     puts 'outcoming'
#   end
# end

# Faye::WebSocket.load_adapter('thin')
# faye_sever = Faye::RackAdapter.new(mount: '/faye', timeout: 45)
# faye_sever.add_extension(ServerAuth.new)
# run faye_sever

# !/usr/bin/ruby

# def save_image(name, res)
#   if Dir.getwd == '/home/rooot/Bureau/simple_ruby_app'
#     if !Dir.exist? 'images'
#       Dir.mkdir('images')
#       Dir.chdir('images')
#     else
#       Dir.chdir('images')
#     end
#   end
#   file = File.open(name.to_s, 'wb')
#   file.write(res.read_body)
#   file.close
# end
# image = [
#   'https://images.unsplash.com/photo-1575936123452-b67c3203c357?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80',
#   'https://images.unsplash.com/photo-1683009427513-28e163402d16?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80',
#   'https://images.unsplash.com/photo-1684029621162-1705b37b51b6?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=387&q=80',
#   'https://images.unsplash.com/photo-1682685796014-2f342188a635?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80',
#   'https://images.unsplash.com/photo-1682685797208-c741d58c2eff?ixlib=rb-4.0.3&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=870&q=80'
# ]
# thread = []
# image.each.with_index do |item, index|
#   thread << Thread.new do
#     puts "thread #{index} started"
#     begin
#       uri = URI(item)
#       res = Net::HTTP.get_response(uri)
#       case res.to_hash['content-type'][0]
#       when 'image/png'
#         save_image("#{index} #{Time.now}.png", res)
#       when 'image/jpg'
#         save_image("#{index} #{Time.now}.png", res)
#       when 'image/jpeg'
#         save_image("#{index} #{Time.now}.png", res)
#       else
#         puts 'error'
#       end
#       puts "thread #{index} end"
#     rescue StandardError
#       puts "error: o, thread #{index} "
#     end
#   end
# end

# # thread.each do |item|
# #   item.join
# # end

# # defining class
# module Geek
#   def say
#     p 'hello how are you'
#   end
# end
# class Geeksforgeeks
#   # include comparable module
#   include Comparable
#   attr :name

#   def >(other)
#     name.length > other.name.length
#   end

#   def initialize(name)
#     @name = name
#   end
#   extend Geek
#   include Geek
# end

# # creating objects
# a1 = Geeksforgeeks.new('G')
# a2 = Geeksforgeeks.new('geeks')

# # using < operator
# Geeksforgeeks.say
