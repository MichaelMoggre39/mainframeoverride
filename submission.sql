-- Mainframe Override Challenge 

-- First, I need to find that forum post from April 2048 about EmptyStack
-- The clue mentioned someone bragging about their dad working there
SELECT id, title, content, date, author 
FROM forum_posts 
WHERE date >= '2048-04-01' AND date < '2048-05-01' 
AND (content ILIKE '%EmptyStack%' OR content ILIKE '%dad%');

-- user 'smart-money-44' posted "Get rich fast"
-- Says "My dad works there and he's got some serious inside intel. Their self-driving taxis are the future"
-- Now I need to find out who this person is

SELECT username, first_name, last_name 
FROM forum_accounts 
WHERE username = 'smart-money-44';

-- Brad Steele. his dad must also be named Steele and work at EmptyStack
-- Let me see who else in the Steele family has forum accounts

SELECT username, first_name, last_name 
FROM forum_accounts 
WHERE last_name = 'Steele';

-- There are multiple Steeles:
-- Andrew Steele (sharp-engine-57) - could be the dad
-- Kevin Steele (stinky-tofu-98) 
-- Brad Steele (smart-money-44) - the one who made the post

-- Now let's check if any Steeles work at EmptyStack
SELECT username, password, first_name, last_name 
FROM emptystack_accounts 
WHERE last_name = 'Steele';

-- Andrew Steele works there with username 'triple-cart-38' and password 'password456'

-- After running 'node mainframe' with Andrew's creds, I got access to internal data
-- Now searching for anything about the taxi project

SELECT * FROM emptystack_messages WHERE body LIKE '%TAXI%' OR subject LIKE '%TAXI%';

-- There's a message from 'your-boss-99' about "Project TAXI"
-- "Deploy Project TAXI by end of week. We need this out ASAP."
-- your-boss-99 seems to be in charge. 

SELECT username, password, first_name, last_name 
FROM emptystack_accounts 
WHERE username = 'your-boss-99';

-- Got the boss credentials: your-boss-99 / notagaincarter (Skylar Singer)
-- Now I need the project ID to shut it down

SELECT id, code FROM emptystack_projects WHERE code = 'TAXI';

-- Project ID is DczE0v2b
-- Running 'node mainframe -stop' with:
-- Username: your-boss-99
-- Password: notagaincarter  
-- Project ID: DczE0v2b

-- Project TAXI has been terminated.