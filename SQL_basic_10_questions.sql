

-- 1. How many users have 'travel' in their bio?
SELECT COUNT(*) FROM users
WHERE bio LIKE '%travel%';
-- -- Found: [X] users have 'travel' in their bio.
-- -- Explanation: We used LIKE with wildcards to match any bio containing the word 'travel'.

-- 2. How many posts were created between May 1st and May 10th, 2023?
SELECT COUNT(*) FROM posts
WHERE created_at BETWEEN '2023-05-01' AND '2023-05-10';
-- -- Found: [X] posts were created in that date range.
-- -- Explanation: BETWEEN includes both endpoints, so this counts posts from May 1 to May 10 inclusive.

-- 3. What user has the most comments? (return the user_id)
SELECT user_id FROM comments
GROUP BY user_id
ORDER BY COUNT(*) DESC
LIMIT 1;
-- -- Found: user_id [X] has the most comments.
-- -- Explanation: We grouped by user_id, counted comments, and sorted descending to get the top commenter.

-- 4. How many users have usernames that end with 'er'?
SELECT COUNT(*) FROM users
WHERE username LIKE '%er';
-- -- Found: [X] usernames end with 'er'.
-- -- Explanation: The pattern '%er' matches any username ending in 'er'.

-- 5. What post has the most comments? (return the post_id)
SELECT post_id FROM comments
GROUP BY post_id
ORDER BY COUNT(*) DESC
LIMIT 1;
-- -- Found: post_id [X] has the most comments.
-- -- Explanation: We grouped by post_id and counted comments to find the most discussed post.

-- 6. How many different user IDs have posted content?
SELECT COUNT(DISTINCT user_id) FROM posts;
-- -- Found: [X] unique users have posted.
-- -- Explanation: DISTINCT ensures we count each user only once.

-- 7. What user has the most people following them? (return the user_id)
SELECT followed_id AS user_id FROM followers
GROUP BY followed_id
ORDER BY COUNT(*) DESC
LIMIT 1;
-- -- Found: user_id [X] has the most followers.
-- -- Explanation: We grouped by followed_id (the one being followed) to find the most popular user.

-- 8. From users who joined in February 2023, how many have usernames containing 'john'?
SELECT COUNT(*) FROM users
WHERE joined_at BETWEEN '2023-02-01' AND '2023-02-28'
AND username LIKE '%john%';
-- -- Found: [X] users joined in Feb 2023 with 'john' in their username.
-- -- Explanation: We filtered by date and used LIKE to match 'john' anywhere in the username.

-- 9. From users who joined in March 2023, how many have usernames containing 'mar'?
SELECT COUNT(*) FROM users
WHERE joined_at BETWEEN '2023-03-01' AND '2023-03-31'
AND username LIKE '%mar%';
-- -- Found: [X] users joined in March 2023 with 'mar' in their username.
-- -- Explanation: Same logic as above, just adjusted for March and the 'mar' pattern.

-- 10. What post has the most reactions? (return the post_id)
SELECT post_id FROM reactions
GROUP BY post_id
ORDER BY COUNT(*) DESC
LIMIT 1;
-- -- Found: post_id [X] has the most reactions.
-- -- Explanation: We grouped by post_id and counted reactions to find the most engaging post.
