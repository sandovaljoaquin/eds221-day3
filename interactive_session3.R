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

# Write for loops 

dog_names <- c("Teddy", "Khora", "Banjo", "Waffle")

# Create example for one data element to put into for loop 

#version with a variable that I can update

pupster <- dog_names
print(paste("My dog's name is", dog_names[pupster]))

# Convert to a for loop 

for(pupster in dog_names) {
  print(paste("My dog's name is", pupster))
}

#Another for-loop example

mass <- seq(from = 0, to = 3, by = 0.5)

#practicing writing the body of the for loop 

i <- mass[1]
new_val <- i + 2 #adding 2 to each value 
print(new_val) #printing the new value 

#write into a for loop 
for(i in mass){
  new_val = i + 2
  print(new_val)
}

#practice same example with indexing 
i <- 1 
new_val <- mass[i] + 2
print(new_val)

#write into a for loop 

for(i in 1:length(mass)){
  new_val <- mass[i] + 2
  print(new_val)
}

# another example with iterating by position(indexing)

tree_height <- c(1, 2, 6, 10)

# example for the first case
val <- tree_height[1] + tree_height[2]
print(val)

#convert into generalizable expression 
i <- 4 
val <- tree_height[i] + tree_height[i+1]
print(val)

seq_along(tree_height)
for (i in seq_along(tree_height)){
  val <- tree_height[i] + tree_height[i +1]
  print(val)
}

#For loops with conditional statements 

animal <- c("cat", "dog", "dog", "zebra", "dog")
one_animal <- animal[1]

i <- 1 

for(i in seq_along(animal)) {
  if(animal[i] == "dog"){
    print("I love dogs!")
  } else {
    print("These are other animals")
  } 
}

# Another for loop example with conditional statements 

# animal species 
species <- c("dog", "elephant", "goat", "dog", "dog", "elephant")

# and their respective ages in human years 
age_human <- c(3, 8, 4, 6, 12, 18)

# convert ages to "animal years" using the following: 
# 1 human year = 7 in dog years
# 1 human year = .88 in elephant years 
# 1 human year = 4.7 in goat years 

i <- 1

# Allocate a space for output 

animal_ages <- vector(mode = "numeric", length = length(species))

for (i in seq_along(species)) {
if (species[i] == "dog") {
  animal_age <- age_human[i] * 7 
 } else if(species[i] == "elephant") {
    animal_age <- age_human[i] * 0.88 
  } else if (species[i] == "goat") {
    animal_age <- age_human[i] * 4.7
  }
 animal_ages[i] <- animal_age # populate empty vector
}

animal_ages

# Another example of storing an output 

tigers <- c(29, 34, 83)
lions <- c(2, 18, 6)

# allocate storage for new values 

big_cats <- vector(mode = "numeric", length = length(tigers))

for (i in seq_along(tigers)) {
  total_cats <- tigers[i] + lions[i]
  big_cats[i] <- total_cats
}
 

