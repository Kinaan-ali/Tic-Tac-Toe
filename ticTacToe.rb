# ruby ticTacToe.rb
module TicTacToe
  LINES = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [1, 5, 9], [2, 5, 8], [3, 5, 7], [1, 4, 7], [3, 6, 9]]

  class Game
    def initialize(player_1_class, player_2_class)
      @board = Array.new(10)
      @current_player = 0
      @p1_id = 0
      @p2_id = 1
      @players = [player_1_class, player_2_class]
    end

    def getBoard()
      puts "----+-----+----"
      @board.each_with_index do |value, index|
        if (index + 1) % 3 == 0
          print (index + 1).to_s
          puts "\n"
          print "----+-----+----"
          puts "\n"
        elsif index + 1 != 10
          print " " + (index + 1).to_s + "  | "
        end
      end
    end


  end



  def play 
    def free_positions?
      @board.each do |value|
        if value == nil
          return 0
        end
      end
    end
    def board_full?
      if !@board.include?(nil)
        return false
      end
    end
    def switch_turns
      if @current_player < 1
        @current_player = 1
      else
        @current_player = 0
      end
    end
    # player.choice
    # if choice == x
    # change number index in biard to that 
    # get board
    # while loop really, until one of those 3 cinditions is fulfilled: board_full? p1_won? p2_won?
    
    
    free_positions?
    puts "Choose index: "
    getBoard
    p1Choice = gets.chomp.to_i - 1
    puts "p2 choose: "
    p2Choice = gets.chomp
    @board[p1Choice] = "X"
    @board.each {|value| puts value}


    # while true do
    #   if board_full? == false
    #     break;
    #   end
    #   puts "Choose index: "
    #   getBoard
    #   p1Choice = gets.chomp
    #   puts "p2 choose: "
    #   p2Choice = gets.chomp
    #   @board.map do |value, index|
    #     puts value, index
    #   end
    # end
  end

  class Player
    
  end

  class Player1
    
  end
  class Player2
    
  end
  class ComputerPlayer
    
  end
end

#puts "Will you be playing against a Computer or a Human player?(choose C for computer or H for human)"
# choice = gets.chomp.downcase
# puts choice
# if choice.equals?("c")
# end