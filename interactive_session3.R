# Basic if statement 

burrito <- 1.5 # assigning an object value 

#write a short if statement 
if(burrito > 2) {
  print("I love burritos")
}


# An exmple with strings 

my_ships <- c("Millenium Falcon", "X-wing", "Tie-Fighter", "Death Star")

stringr::str_detect(my_ships, pattern = "r")

phrase <- "I love burritos"

if(stringr:: str_detect(phrase, "love")) {
  print("Big burrito fan")
}

# Basic if-else statement 

pika <- 59.1 # storing a value to an object

if(pika > 60) { #Define size of mega pika 
  print("mega pika")
} else {# otherwise, print normal 
  print("normal pika")
}

# Another example with strings 

food <- "I love tacos"

if(stringr::str_detect(food, pattern = "burritos")) {
  print("yay burritos")
} else {
  print("what about burritos")
}


#More options with if-else if-else statements
marmot <-3.8

if(marmot < 0.5) {
  print("small")
} else if(marmot >= 0.5 & marmot < 3) {
} else {
  print("a large marmot")
}

# Use the switch function to write complicated if else statements
# All of this code is the same as several if-else statements
species <- "mouse"

switch(species,
       "cat" = print("Meow"), #same as writing an if statement
       "dog" = print("Woof"),#same as else if statement
       "mouse" = print("Squeak"))
       
# see next week dplyr::case_when()






