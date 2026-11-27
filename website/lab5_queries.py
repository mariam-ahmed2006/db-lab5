LAB5_QUERIES = {
    "F2.1": """
        SELECT
            bd.book_id,
            bd.title,
            bd.price,
            bd.category_name,
            bd.author_name,
            ROUND((SELECT AVG(price) FROM BOOK), 2) AS avg_library_price
        FROM book_details bd
        WHERE bd.price > (SELECT AVG(price) FROM BOOK)
        ORDER BY bd.price DESC, bd.book_id ASC
    """,
    "F2.2a": """
        SELECT b.book_id, b.title, b.price, b.publish_year
        FROM BOOK b
        WHERE NOT EXISTS (
            SELECT 1 FROM LOAN l WHERE l.book_id = b.book_id
        )
        ORDER BY b.book_id
    """,
    "F2.2b": """
        SELECT m.member_id, m.name, m.email, m.join_date
        FROM MEMBER m
        WHERE NOT EXISTS (
            SELECT 1 FROM LOAN l WHERE l.member_id = m.member_id
        )
        ORDER BY m.member_id
    """,
    "F2.3a": """
        SELECT
            bd.category_name,
            bd.title,
            bd.price
        FROM book_details bd
        WHERE bd.price = (
            SELECT MAX(bd2.price)
            FROM book_details bd2
            WHERE bd2.category_id = bd.category_id
        )
        ORDER BY bd.category_name, bd.book_id
    """,
    "F2.3b": """
        SELECT
            bd.book_id,
            bd.title,
            bd.category_name,
            bd.price,
            ROUND((
                SELECT AVG(bd2.price)
                FROM book_details bd2
                WHERE bd2.category_id = bd.category_id
            ), 2) AS category_avg_price
        FROM book_details bd
        WHERE bd.price > (
            SELECT AVG(bd2.price)
            FROM book_details bd2
            WHERE bd2.category_id = bd.category_id
        )
        ORDER BY bd.category_name, bd.price DESC, bd.book_id
    """,
    "F2.4a_avg": """
        SELECT ROUND(AVG(member_loans), 2) AS avg_loans_per_member
        FROM (
            SELECT COUNT(l.loan_id) AS member_loans
            FROM MEMBER m
            LEFT JOIN LOAN l ON l.member_id = m.member_id
            GROUP BY m.member_id
        ) t
    """,
    "F2.4a_above": """
        SELECT
            m.member_id,
            m.name,
            m.email,
            COUNT(l.loan_id) AS loan_count
        FROM MEMBER m
        LEFT JOIN LOAN l ON l.member_id = m.member_id
        GROUP BY m.member_id, m.name, m.email
        HAVING COUNT(l.loan_id) > (
            SELECT AVG(member_loans)
            FROM (
                SELECT COUNT(l2.loan_id) AS member_loans
                FROM MEMBER m2
                LEFT JOIN LOAN l2 ON l2.member_id = m2.member_id
                GROUP BY m2.member_id
            ) t
        )
        ORDER BY loan_count DESC, m.member_id
    """,
    "F2.4b": """
        SELECT a.author_id, a.name, a.country
        FROM AUTHOR a
        WHERE EXISTS (
            SELECT 1
            FROM BOOK b
            JOIN LOAN l ON l.book_id = b.book_id
            WHERE b.author_id = a.author_id
        )
        ORDER BY a.author_id
    """,
    "F2.5a": """
        SELECT
            b.book_id,
            b.title,
            COUNT(r.review_id) AS review_count,
            COALESCE(ROUND(AVG(r.rating), 2), 0) AS avg_rating,
            CASE
                WHEN COUNT(r.review_id) = 0 THEN 'No review'
                WHEN AVG(r.rating) >= 4.5 THEN 'Excellent'
                WHEN AVG(r.rating) >= 3.5 THEN 'Good'
                ELSE 'Fair'
            END AS rating_label
        FROM BOOK b
        LEFT JOIN REVIEW r ON r.book_id = b.book_id
        GROUP BY b.book_id, b.title
        ORDER BY b.book_id
    """,
    "F2.5b": """
        SELECT
            b.book_id,
            b.title,
            COUNT(r.review_id) AS review_count,
            ROUND(AVG(r.rating), 2) AS avg_rating
        FROM BOOK b
        JOIN REVIEW r ON r.book_id = b.book_id
        GROUP BY b.book_id, b.title
        HAVING AVG(r.rating) > (SELECT AVG(rating) FROM REVIEW)
        ORDER BY avg_rating DESC, b.book_id
    """,
    "F2.6a": """
        SELECT country FROM AUTHOR
        UNION
        SELECT country FROM PUBLISHER
        ORDER BY country
    """,
    "F2.6b": """
        SELECT country FROM AUTHOR
        INTERSECT
        SELECT country FROM PUBLISHER
        ORDER BY country
    """,
    "F2.6c": """
        SELECT country FROM AUTHOR
        EXCEPT
        SELECT country FROM PUBLISHER
        ORDER BY country
    """,
    "F2.6d": """
        SELECT name, 'Author' AS person_type FROM AUTHOR
        UNION ALL
        SELECT name, 'Member' AS person_type FROM MEMBER
        ORDER BY name
    """,
}