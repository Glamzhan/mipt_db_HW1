CREATE TABLE "transactions" (
  "transaction_id" integer PRIMARY KEY,
  "product_id" integer,
  "customer_id" integer,
  "transaction_date" timestamp,
  "online_order" bool,
  "order_status" text,
  "list_price" float,
  "standard_cost" float
);

CREATE TABLE "customers" (
  "id" integer PRIMARY KEY,
  "first_name" text,
  "last_name" text,
  "gender" text,
  "DOB" date,
  "job_title" text,
  "job_industry_category" text,
  "wealth_segment" text,
  "deceased_indicator" text,
  "owns_car" text,
  "address" text,
  "postcode" text
);

CREATE TABLE "products" (
  "id" integer PRIMARY KEY,
  "product_line" text,
  "product_class" text,
  "product_size" text,
  "brand" text
);

CREATE TABLE "postcodes" (
  "id" text PRIMARY KEY,
  "state" text,
  "property_valuation" text
);

CREATE TABLE "states" (
  "id" text PRIMARY KEY,
  "country" text
);

ALTER TABLE "transactions" ADD CONSTRAINT "transactions_customer" FOREIGN KEY ("customer_id") REFERENCES "customers" ("id");

ALTER TABLE "transactions" ADD CONSTRAINT "transactions_product" FOREIGN KEY ("product_id") REFERENCES "products" ("id");

ALTER TABLE "customers" ADD CONSTRAINT "customer_postcode" FOREIGN KEY ("postcode") REFERENCES "postcodes" ("id");

ALTER TABLE "postcodes" ADD CONSTRAINT "postcode_state" FOREIGN KEY ("state") REFERENCES "states" ("id");

INSERT INTO states VALUES
('NSW', 'Australia'),
('VIC', 'Australia'),
('QLD', 'Australia');

INSERT INTO postcodes VALUES
('2557', 'NSW', '7'),
('3150', 'VIC', '8'),
('4064', 'QLD', '9');

INSERT INTO customers VALUES
(2950,'Jill','Stansfield','Female','1965-04-21','Recruiter','Financial Services','Mass Customer','N','Yes','9 Hilltop Road','2557'),
(3120,'Daryl','Baldrick','Male','1978-09-09','Senior Financial Analyst','Retail','Mass Customer','N','Yes','12 Brown Street','3150'),
(402,'Blair','Goddard','Male','1971-01-19','Managing Director','Property','Mass Customer','N','Yes','44 Ocean View Avenue','4064');

INSERT INTO products VALUES
(2,'Standard','medium','medium','Solex'),
(3,'Standard','medium','large','Trek Bicycles'),
(37,'Standard','low','medium','OHM Cycles');

INSERT INTO transactions VALUES
(1,2,2950,'2017-02-25 00:00:00',FALSE,'Approved',71.49,53.62),
(2,3,3120,'2017-05-21 00:00:00',TRUE,'Approved',2091.47,388.92),
(3,37,402,'2017-10-16 00:00:00',FALSE,'Approved',1793.43,248.82);


