def wtf_pyramid
  puts "Salut, bienvenue dans ma super pyramide !"
  puts "Combien d'étages veux-tu ? (nombre impair)"
  print "> "
  floors = gets.chomp.to_i

  if floors.even?
    puts "Choisis un nombre impair !"
    return
  end

  middle = floors / 2

  floors.times do |i|
    if i <= middle
      spaces = " " * (middle - i)
      hashes = "#" * (2 * i + 1)
    else
      spaces = " " * (i - middle)
      hashes = "#" * (2 * (floors - i) - 1)
    end

    puts spaces + hashes
  end
end

def perform
  wtf_pyramid
end

perform
