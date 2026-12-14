CREATE TABLE librarian (
  id uuid DEFAULT gen_random_uuid(),
  name VARCHAR NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NULL,
  PRIMARY KEY (id)
)

table librarian;

INSERT INTO 
  librarian (name) 
VALUES 
  ('Kimberli OGrogane'),
  ('Jeffie Mose'),
  ('Mikey Hillyatt'),
  ('Daphene Styant'),
  ('Paige Pierucci'),
  ('Anna-maria Vlasov'),
  ('Tam Bowne'),
  ('Granthem Dust'),
  ('Nickie McTavy'),
  ('Reinaldos Cradoc');

CREATE TABLE member (
  id uuid DEFAULT gen_random_uuid(),
  name VARCHAR NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NULL,
  PRIMARY KEY (id)
)

INSERT INTO 
  member (name)
VALUES
  ('Martina Scartifield'),
  ('Theo Hallin'),
  ('Adrien Tokell'),
  ('Marcella McPhillips'),
  ('Todd Wesgate'),
  ('Keely McComish'),
  ('Gail Bardwell'),
  ('Helge Murcott'),
  ('Rosco Skeermor'),
  ('Mathe Knowler');

table member;

CREATE TABLE category (
  id SERIAL,
  name VARCHAR NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NULL,
  PRIMARY KEY (id)
)

INSERT INTO 
  category (name)
VALUES
  ('Fiction'),
  ('Non-Fiction'),
  ('Science & Technology'),
  ('Education & Textbooks'),
  ('Business & Economics'),
  ('Self-Help & Personal Development'),
  ('History & Biography'),
  ('Romance'),
  ('Mystery & Thriller'),
  ('Horror');

table category;

CREATE TABLE book_shelf (
  id SERIAL,
  bookshelf_code VARCHAR(10) NOT NULL UNIQUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NULL,
  category_id INT NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (category_id) REFERENCES category (id)
)

INSERT INTO 
  book_shelf (bookshelf_code, category_id)
VALUES
  ('SHELF00001', 10),
  ('SHELF00002', 9),
  ('SHELF00003', 8),
  ('SHELF00004', 7),
  ('SHELF00005', 6),
  ('SHELF00006', 5),
  ('SHELF00007', 4),
  ('SHELF00008', 3),
  ('SHELF00009', 2),
  ('SHELF00010', 1);

table book_shelf;

CREATE TABLE book (
  id uuid DEFAULT gen_random_uuid(),
  name VARCHAR NOT NULL,
  publisher VARCHAR NOT NULL,
  year_published INT NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NULL,
  category_id INT NOT NULL,
  bookshelf_id INT NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (category_id) REFERENCES category (id),
  FOREIGN KEY (bookshelf_id) REFERENCES book_shelf (id)
)

INSERT INTO 
  book (name, publisher, year_published, category_id, bookshelf_id)
VALUES
  ('The Lost Kingdom', 'Penguin Random House', 2020, 1, '10'),
  ('The Midnight Garden', 'Simon & Schuster', 2019, 1, '10'),

  ('The Power of Knowledge', 'Oxford University Press', 2022, 2, '9'),
  ('Understanding Human Nature', 'Pearson', 2023, 2, '9'),

  ('Introduction to Artificial Intelligence', 'Springer', 2023, 3, '8'),
  ('Modern Web Development', 'Packt Publishing', 2024, 3, '8'),

  ('Advanced Mathematics', 'Erlangga', 2020, 4, '7'),
  ('Fundamentals of Physics', 'McGraw Hill', 2022, 4, '7'),

  ('The Art of Business Strategy', 'Wiley', 2021, 5, '6'),
  ('Financial Management', 'Cengage Learning', 2023, 5, '6'),

  ('Building Better Habits', 'Gramedia Pustaka Utama', 2022, 6, '5'),
  ('Mastering Your Time', 'HarperCollins', 2021, 6, '5'),

  ('World History Explained', 'Oxford University Press', 2018, 7, '4'),
  ('The Life of Great Leaders', 'Random House', 2020, 7, '4'),

  ('Love Beyond the Stars', 'Gramedia Pustaka Utama', 2021, 8, '3'),
  ('Letters to My First Love', 'Bentang Pustaka', 2020, 8, '3'),

  ('The Silent Witness', 'HarperCollins', 2022, 9, '2'),
  ('Secrets in the Dark', 'Penguin Random House', 2021, 9, '2'),

  ('The Haunted House', 'Gramedia Pustaka Utama', 2020, 10, '1'),
  ('The Curse of Blackwood', 'Bentang Pustaka', 2023, 10, '1');

table book;

CREATE TABLE book_borrowing (
  id uuid DEFAULT gen_random_uuid(),
  member_id uuid NOT NULL,
  book_id uuid NOT NULL,
  librarian_id uuid NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (id),
  FOREIGN KEY (member_id) REFERENCES member (id),
  FOREIGN KEY (book_id) REFERENCES book (id),
  FOREIGN KEY (librarian_id) REFERENCES librarian (id)
)

INSERT INTO 
  book_borrowing (member_id, book_id, librarian_id)
VALUES
  ('d854a154-232a-4f53-9f36-0ee4bf853a04', '929611e8-918e-4f43-931f-07e8d5034ec6', '57e12a71-8800-4d61-ba94-a69a8b87b06a'),
  ('1a26b304-4d83-405c-9989-031f7d83fa6b', 'ed3bb59d-feef-48d0-accf-2d7eafa4c6ca', '6894be81-70a7-4220-9144-07a0d64b70e4'),
  ('a58ebbd2-8dd5-4330-af16-6425519622db', 'fa515573-8b6a-4494-9cff-88fcf15740cd', 'f2155a4e-52d1-4f71-9268-14c1926fef9a'),
  ('bb93f055-2c15-409d-a15c-7a3363c73f7a', 'dbe68bb1-5e02-4791-99dc-63a967e33c66', '3cf315f2-c2b7-498a-90a3-59e77ac326c3'),
  ('870e3175-d7bb-4cda-ad04-ebfa0caf794f', 'fa515573-8b6a-4494-9cff-88fcf15740cd', '59f696b2-388b-4563-be1d-850894685056'),
  ('a73bcd0f-9f7c-4406-a93a-43743f8c292e', '38ca4180-bcf2-4978-b716-1fd45fa55ad7', 'e77de5ff-0a6f-4068-b052-ce55b14debc9'),
  ('2d6b6aff-18b0-43eb-9593-8091b286f842', 'ed3bb59d-feef-48d0-accf-2d7eafa4c6ca', 'e6136ec5-3297-42a2-80bd-08d012b6d1cd'),
  ('305937ea-de93-4270-a190-189363ab3465', 'def903f4-e1e0-4973-9bdb-6adbd2755411', '06ae4da7-67d0-489f-9ba9-bef82d420c22'),
  ('0c0840cf-fdfe-4926-823e-345011da75ec', 'ed3bb59d-feef-48d0-accf-2d7eafa4c6ca', '7a4b7856-8881-4b5e-9e2b-ff4d47a6880d'),
  ('4bb988f4-9521-41a7-9b04-1cfe2b873f2b', '1b048c3b-5ab9-49e0-9c16-3ff3ea70706c', 'a2858834-834a-40a3-b773-fda33e30e08d');

table book_borrowing;
