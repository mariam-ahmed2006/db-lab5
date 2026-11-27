USE lab4_2304242;

INSERT INTO AUTHOR (author_id, name, country, image_url) VALUES
(1, 'Naguib Mahfouz', 'Egypt', 'images/Naguib Mahfouz.jpg'),
(2, 'J.K. Rowling', 'United Kingdom', 'images/J.K. Rowling.jpg'),
(3, 'George Orwell', 'United Kingdom', 'images/George Orwell.jpg'),
(4, 'Salma Adel', 'Egypt', NULL),
(5, 'Carlos Ruiz Zafon', 'Spain', NULL)
ON DUPLICATE KEY UPDATE author_id = VALUES(author_id);

INSERT INTO PUBLISHER (publisher_id, name, country) VALUES
(1, 'Dar Al Shorouk', 'Egypt'),
(2, 'Bloomsbury', 'United Kingdom'),
(3, 'Penguin', 'United Kingdom')
ON DUPLICATE KEY UPDATE publisher_id = VALUES(publisher_id);

INSERT INTO CATEGORY (category_id, name) VALUES
(1, 'Literature'),
(2, 'Fantasy'),
(3, 'History')
ON DUPLICATE KEY UPDATE category_id = VALUES(category_id);

INSERT INTO BOOK (book_id, title, price, publish_year, author_id, publisher_id, category_id, image_url) VALUES
(1, 'Palace Walk', 18.00, 1956, 1, 1, 1, 'images/Palace Walk.jpg'),
(2, 'The Thief and the Dogs', 16.00, 1961, 1, 1, 1, 'images/The Thief and the Dogs.jpg'),
(3, 'Harry Potter and the Philosophers Stone', 25.00, 1997, 2, 2, 2, 'images/Harry Potter and the Philosopher Stone.jpg'),
(4, 'Harry Potter and the Chamber of Secrets', 22.00, 1998, 2, 2, 2, 'images/Harry Potter and the Chamber of Secrets.jpg'),
(5, 'Animal Farm', 15.00, 1945, 3, 3, 1, 'images/Animal Farm.jpg'),
(6, 'Nineteen Eighty-Four', 20.00, 1949, 3, 3, 1, 'images/Nineteen Eighty-Four.jpg'),
(7, 'Cairo Trilogy', 12.50, 1957, 1, 3, 1, NULL),
(8, 'Egyptian Stories', 10.00, 1960, 1, 1, 1, NULL),
(9, 'Fantastic Beasts', 30.00, 2001, 2, 2, 2, NULL),
(10, 'Homage to Catalonia', 17.50, 1938, 3, 3, 3, NULL)
ON DUPLICATE KEY UPDATE book_id = VALUES(book_id);

INSERT INTO MEMBER (member_id, name, email, join_date) VALUES
(1, 'Amina Ali', 'amina@example.test', '2026-09-01'),
(2, 'Nour Ahmed', 'nour@example.test', '2026-09-02'),
(3, 'Omar Hassan', 'omar@example.test', '2026-09-03'),
(4, 'Layla Adel', 'layla@example.test', '2026-09-04'),
(5, 'Hana Mostafa', 'hana@example.test', '2026-09-05')
ON DUPLICATE KEY UPDATE member_id = VALUES(member_id);

INSERT INTO LOAN (loan_id, book_id, member_id, loan_date, return_date) VALUES
(1, 1, 1, '2026-10-01', '2026-10-10'),
(2, 3, 1, '2026-10-12', NULL),
(3, 5, 2, '2026-10-02', '2026-10-09'),
(4, 1, 2, '2026-10-11', '2026-10-18'),
(5, 2, 3, '2026-10-15', NULL),
(6, 3, 1, '2026-10-01', '2026-10-08'),
(7, 4, 4, '2026-10-20', NULL),
(8, 5, 1, '2026-10-10', '2026-10-17'),
(9, 3, 2, '2026-10-22', NULL),
(10, 6, 3, '2026-10-02', '2026-10-12'),
(11, 7, 1, '2026-10-20', '2026-10-28'),
(12, 8, 4, '2026-10-03', '2026-10-13')
ON DUPLICATE KEY UPDATE loan_id = VALUES(loan_id);

INSERT INTO REVIEW (review_id, book_id, member_id, rating, review_date) VALUES
(1, 1, 1, 5, '2026-10-11'),
(2, 1, 2, 3, '2026-10-19'),
(3, 3, 1, 5, '2026-10-14'),
(4, 3, 2, 4, '2026-10-23'),
(5, 2, 3, 4, '2026-10-16'),
(6, 4, 4, 3, '2026-10-21'),
(7, 5, 2, 5, '2026-10-10'),
(8, 6, 3, 2, '2026-10-13'),
(9, 9, 1, 5, '2026-10-25')
ON DUPLICATE KEY UPDATE review_id = VALUES(review_id);