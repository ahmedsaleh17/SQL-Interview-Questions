
SELECT
  msg_id, 
  length(content) - length(trim(replace(content, ' ', ''))) + 1  AS word_count
FROM chat_msgs 
