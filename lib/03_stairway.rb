def play_game
  position = 0

  while position < 10
    dice = rand(1..6)
    puts "Tu as lancé : #{dice}"

    if dice == 5 || dice == 6
      position += 1
      puts "Tu montes à la marche #{position}"
    elsif dice == 1 && position > 0
      position -= 1
      puts "Tu descends à la marche #{position}"
    else
      puts "Tu restes à la marche #{position}"
    end
  end

  puts "Bravo ! Tu as atteint la 10ème marche !"
end


def average_finish_time
  total_turns = 0
  games = 100

  games.times do
    position = 0
    turns = 0

    while position < 10
      dice = rand(1..6)
      turns += 1

      if dice == 5 || dice == 6
        position += 1
      elsif dice == 1 && position > 0
        position -= 1
      end
    end

    total_turns += turns
  end

  average = total_turns.to_f / games
  puts "En moyenne, il faut #{average} tours pour gagner."
end


def perform
  # play_game        
  average_finish_time
end

perform
