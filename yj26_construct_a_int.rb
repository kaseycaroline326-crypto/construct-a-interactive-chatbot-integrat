# yj26_construct_a_int.rb

require 'socket'
require 'json'

class ChatbotIntegrator
  def initialize(host, port)
    @host = host
    @port = port
    @socket = TCPSocket.new(@host, @port)
  end

  def connect
    puts "Connected to #{@host}:#{@port}"
  end

  def send_message(message)
    @socket.puts(message)
  end

  def receive_response
    response = @socket.gets
    JSON.parse(response)
  end

  def close
    @socket.close
  end
end

class Chatbot
  def initialize(integrator)
    @integrator = integrator
  end

  def start_conversation
    @integrator.connect
    loop do
      print "User: "
      user_input = gets.chomp
      @integrator.send_message(user_input)
      response = @integrator.receive_response
      puts "Chatbot: #{response['response']}"
    end
  end
end

# Example usage
integrator = ChatbotIntegrator.new('localhost', 2000)
chatbot = Chatbot.new(integrator)
chatbot.start_conversation