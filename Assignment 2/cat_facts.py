import requests # Module for pulling data from an API
import random # Module for randomising

cat_facts = int(input("Choose a number of cat facts between 1-10: ")) # Allows user to input how many facts they would like to see

'''
This code fetches free cat facts from this API in a JSON format when requests.get is used. The request would continue if the status 
code is 200, or it would fail and print "Something went wrong". If successful, the facts are then printed into the 'facts'
list, which is an empty list specifically for this purpose. 
'''
endpoint1 = "https://catfact.ninja/facts" # This API is free and does not require a key

response = requests.get(url = endpoint1) # This sends a request to the API using endpoint1 which specifies the URL

if response.status_code == 200: # This checks if the request worked. 200 means it has been successful.
    data = response.json() # Converts the data from the API so it is readable in python
else:
    print("Something went wrong") # This displays if the data could not be fetched from the API.

facts = [] # This creates an empty list where facts will be added using .append
for item in data ["data"]:
    facts.append(item["fact"])

selected_facts = facts[:cat_facts]

'''
I decided to add fun cat themed messages to add some creativity to it. I decided to use the length
of the characters as they were displayed in the dictionaries and allowed me to add an in built function.
I added fun comments to add an element of fun for the user.
'''

def cat_message(single_fact):
    # This is for facts that are less than 30 characters
    if len(single_fact) < 30:
        return "Short but clawsome!"
    # This is for facts that are less than 50 characters
    elif len(single_fact) < 50:
        return "Purrhaps you didn't know this!"
    # This is for facts that are less than 100 characters
    elif len(single_fact) < 100 :
        return "Paws-itively educational!"
    # This is for any other facts that don't fall into those categories
    else:
        return "That's a purr-fect fact!"

'''
I then decided to use slicing for the facts for it gives a preview for the user, in which 
they have a choice in whether they would like to continue or not. This adds an element of interactivity
for the user. A for loop was used so it could loop through each individual fact, instead of all facts at
once which gives a smooth user experience.
'''

for fact in selected_facts:
    print()
    preview = fact[:20] # Slices and shows the first 20 characters
    print(f"preview: {preview}")
    full_fact = input("Do you wish to see the full fact? y/n: ").lower() # .lower() incase the user uses a capital 'Y' or 'N'
    print() # Added for spacing and readability

    if full_fact == "y":
        print(f"Full fact: {fact}")

    else:
        print("Okay, this is the end of the facts")
        break # Ends the loop

    print(cat_message(fact))

'''
For my additional module, I chose import random as it gives the user a 'Bonus fact' to finsh the code off. I added it at
the end so it ties the project together and so it displays nicely in the .txt file. I added a generic message to 
add some creativity. I used random.choice() so that any fact comes up by random as an element of surprise.
'''

random_fact = random.choice(facts)
print() # Spacing for readability
print(f"Bonus cat fact: {random_fact}")
print("Bet you didn't know that about cats!")

'''
When creating my .txt file I encountered an issue with the file encoding, hence why I had to specify utf-8 so it writes it
in a clean format and any formatting issues are resolved.
'''

with open("cat_facts.txt", 'w', encoding ='utf-8') as f:
    f.write("Cat facts:\n") # \n to add a new line for readability 
    for fact in selected_facts:
        f.write(f"- {fact}\n")
    f.write(f"\n- Bonus cat fact: {random_fact}\n")

