def signup
  puts "Définis ton mot de passe :"
  print "> "
  password = gets.chomp
  return password
end

def login(password)
  input = ""

  while input != password
    puts "Entre ton mot de passe :"
    print "> "
    input = gets.chomp

    if input != password
      puts "Mot de passe incorrect."
    end
  end
end

def welcome_screen
  puts "Bienvenue dans la zone secrète 🕵️"
  puts "Voici les informations top secrètes..."
end

def perform
  password = signup
  login(password)
  welcome_screen
end

perform
