# ruby ticTacToe.rb
module TicTacToe
  LINES = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [1, 5, 9], [2, 5, 8], [3, 5, 7], [1, 4, 7], [3, 6, 9]]

  class Game
    def initialize(player_1_class, player_2_class)
      @board = Array.new(9)
      @current_player = 0
      @players = [player_1_class, player_2_class]
    end

    def getBoard()
      puts "----+-----+----"
      @board.each_with_index do |value, index|
        if (index + 1) % 3 == 0
          if value.nil?
            print (index + 1).to_s
            puts "\n"
            print "----+-----+----"
            puts "\n"
          else
            print value
            puts "\n"
            print "----+-----+----"
            puts "\n"
          end
        elsif index + 1 != 10
          if value.nil?
            print " " + (index + 1).to_s + "  | "
          else
            print " " + value + "  | "
          end
        end
      end
    end


  end



  def play 
    player1 = Player.new(0)
    player2 = Player.new(1)
    def position_free?(position)
      if !@board[position].nil?
        return false
      end
    end
    def in_range?(choice)
      if choice < 0 || choice > 8
        return false
      else
        return true
      end
    end
    def switch_turns
      if @current_player < 1
        @current_player = 1
      else
        @current_player = 0
      end
    end
    
    while true do
      if !@board.include?(nil)
        break;
      end
      puts "Choose index: "
      getBoard
      if @current_player == player1.id 
        print("Player 1: ")
        choice = player1.get_choice
        while position_free?(choice) == false
          print "Index already occupied, try again: "
          choice = player1.get_choice
        end
        @board[choice] = "X"
      else
        print("Player 2: ")
        choice = player2.get_choice
        while position_free?(choice) == false
          print "Index already occupied, try again: "
          choice = player2.get_choice
        end
        @board[choice] = "O"
      end
      
      switch_turns
      getBoard
      print @board
    end
  end

  class Player
    def initialize(id)
      @id = id
    end
    def id
      return @id
    end
    def get_choice
      while true
        @player_choice = gets.chomp.to_i - 1
        if in_range?(@player_choice) == true
          break;
        else
          print "Chosen space is invalid, please choose a free space from the numbers shown on the board: "
        end
      end
      return @player_choice
    end
    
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