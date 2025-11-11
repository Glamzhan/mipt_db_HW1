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
