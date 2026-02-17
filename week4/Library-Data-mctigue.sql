-- Insert 3 rows into each table (in FK-safe order)

SET search_path TO library;

-- PUBLISHER (3)
INSERT INTO publisher (name, address, phone) VALUES
                                                 ('Penguin Books', '375 Hudson St, New York, NY', '212-366-2000'),
                                                 ('O''Reilly Media', '1005 Gravenstein Hwy N, Sebastopol, CA', '800-998-9938'),
                                                 ('Pearson', '221 River St, Hoboken, NJ', '201-236-7000');

-- LIBRARY_BRANCH (3) - explicitly set IDs so later inserts are deterministic
INSERT INTO library_branch (branch_id, branch_name, address) VALUES
                                                                 (1, 'Downtown Branch', '10 Main St'),
                                                                 (2, 'Westside Branch', '200 West Ave'),
                                                                 (3, 'Campus Branch', '1 University Blvd');

-- BORROWER (3) - explicitly set card numbers for deterministic loans
INSERT INTO borrower (card_no, name, address, phone) VALUES
                                                         (1001, 'Alice Johnson', '12 Oak St', '555-0101'),
                                                         (1002, 'Brian Lee', '55 Pine Rd', '555-0102'),
                                                         (1003, 'Carla Gomez', '99 Maple Ave', '555-0103');

-- BOOK (3) - explicitly set book_id for deterministic relationships
INSERT INTO book (book_id, title, publisher_name) VALUES
                                                      (1, 'Database Concepts', 'Pearson'),
                                                      (2, 'Learning SQL', 'O''Reilly Media'),
                                                      (3, 'Classic Literature Collection', 'Penguin Books');

-- BOOK_AUTHORS (3)
INSERT INTO book_authors (book_id, author_name) VALUES
                                                    (1, 'Thomas Connolly'),
                                                    (2, 'Alan Beaulieu'),
                                                    (3, 'Jane Austen');

-- BOOK_COPIES (3)
INSERT INTO book_copies (book_id, branch_id, no_of_copies) VALUES
                                                               (1, 1, 5),
                                                               (2, 2, 3),
                                                               (3, 3, 7);

-- BOOK_LOANS (3)
INSERT INTO book_loans (book_id, branch_id, card_no, date_out, due_date) VALUES
                                                                             (1, 1, 1001, '2026-02-01', '2026-02-15'),
                                                                             (2, 2, 1002, '2026-02-03', '2026-02-17'),
                                                                             (3, 3, 1003, '2026-02-05', '2026-02-19');