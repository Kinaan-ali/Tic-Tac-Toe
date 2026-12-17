# ruby test.rb
require_relative "ticTacToe"
include TicTacToe
board = Game.new("p1", "p2")
board.getBoard()
board.play
