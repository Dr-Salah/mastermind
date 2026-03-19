#  player is playing, computer is creating
#  function: create code, colors, array of 4, random and save in a variable
#  make a guess, give the player a text of color initials every turn and add colors 
#  analyze the guess go through the code |color| if the solution contains the color
#  red if in same place, white if wrong place
#  before that, an array of empty four, add to it
#  give the feedback every guess 12 times
#  with the feedback, give the color options 
#  if solved return, if still make another guess
#  if out of guesses lose

Colors = ['r', 'b', 'y', 'g', 'p', 'o']

class Game

  attr_accessor :code

  def create_code
  Array.new(4) {Colors.sample}
  end

  def initialize
    @code = create_code
  end

  def take_guess
  puts 'make a guess'
  puts 'colors are: r-red, b-blue, y-yellow, g-green, p-purple, o-orange'
  guess = gets.chomp
  guess_array = guess.split('')
  guess_array
  end

  def play
    
    12.times do
      output = []
      guess = take_guess
      guess.each_with_index do |x, i|
        if code.include?(x)
          if code.index(x) == i
            output.push('redtag')
          else
            output.push('whitetag')
          end
        end
      end
      #here we didnt apply the special case of 
      #when the code contains two similar colors
      if output == ['redtag', 'redtag', 'redtag', 'redtag']
        puts 'win'
        #pay attention to this keyword
      end
      p output
    end
    
  end

end

my_game = Game.new
my_game.play

