QUERIES = {
    "F2.1": """
SELECT b.book_id, b.title, b.price, b.publish_year, c.name AS category_name
FROM BOOK b JOIN CATEGORY c ON b.category_id = c.category_id
WHERE b.title LIKE %s AND b.price BETWEEN %s AND %s
  AND (%s = 0 OR b.category_id = %s)
ORDER BY b.price ASC, b.book_id ASC
""",
    "F2.2": """
SELECT b.book_id, b.title, b.price, b.publish_year, a.name AS author_name,
       p.name AS publisher_name, c.name AS category_name
FROM BOOK b
JOIN AUTHOR a ON b.author_id = a.author_id
JOIN PUBLISHER p ON b.publisher_id = p.publisher_id
JOIN CATEGORY c ON b.category_id = c.category_id
ORDER BY b.book_id
""",
    "F2.3a": """
SELECT c.category_id, c.name AS category_name, COUNT(b.book_id) AS book_count,
       COALESCE(ROUND(AVG(b.price), 2), 0) AS average_price
FROM CATEGORY c LEFT JOIN BOOK b ON b.category_id = c.category_id
GROUP BY c.category_id, c.name
ORDER BY c.category_id
""",
    "F2.3b": """
SELECT a.author_id, a.name AS author_name, COUNT(b.book_id) AS book_count
FROM AUTHOR a JOIN BOOK b ON b.author_id = a.author_id
GROUP BY a.author_id, a.name
HAVING COUNT(b.book_id) >= 2
ORDER BY a.author_id
""",
    "F2.3c": """
SELECT COALESCE(SUM(price), 0) AS total_price, COALESCE(MIN(price), 0) AS smallest_price,
       COALESCE(MAX(price), 0) AS largest_price
FROM BOOK
""",
    "F2.4a": """
SELECT l.loan_id, b.title, m.name AS member_name, l.loan_date
FROM LOAN l
JOIN BOOK b ON l.book_id = b.book_id
JOIN MEMBER m ON l.member_id = m.member_id
WHERE l.return_date IS NULL
ORDER BY l.loan_date, l.loan_id
""",
    "F2.4b": """
SELECT m.member_id, m.name AS member_name, m.email
FROM MEMBER m LEFT JOIN LOAN l ON l.member_id = m.member_id
WHERE l.loan_id IS NULL
ORDER BY m.member_id
""",
    "F2.4c": """
SELECT b.book_id, b.title
FROM BOOK b LEFT JOIN LOAN l ON l.book_id = b.book_id
WHERE l.loan_id IS NULL
ORDER BY b.book_id
""",
    "F2.5a": """
SELECT b.book_id, b.title, COUNT(l.loan_id) AS loan_count
FROM BOOK b JOIN LOAN l ON l.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY COUNT(l.loan_id) DESC, b.book_id ASC
LIMIT 3
""",
    "F2.5b": """
SELECT m.member_id, m.name AS member_name, COUNT(l.loan_id) AS loan_count
FROM MEMBER m JOIN LOAN l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
ORDER BY COUNT(l.loan_id) DESC, m.member_id ASC
LIMIT 1
""",
    "F2.6a": """
SELECT a.author_id, a.name AS author_name, COUNT(b.book_id) AS book_count
FROM AUTHOR a LEFT JOIN BOOK b ON b.author_id = a.author_id
GROUP BY a.author_id, a.name
ORDER BY a.author_id
""",
    "F2.6b": """
SELECT b.book_id, b.title, a.name AS author_name, p.name AS publisher_name, a.country
FROM BOOK b
JOIN AUTHOR a ON b.author_id = a.author_id
JOIN PUBLISHER p ON b.publisher_id = p.publisher_id
WHERE a.country = p.country
ORDER BY b.book_id
""",
}
