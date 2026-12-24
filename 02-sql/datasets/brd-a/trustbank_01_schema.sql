-- TrustBank Ltd. — reference schema (MySQL 8.x)
DROP DATABASE IF EXISTS trustbank;
CREATE DATABASE trustbank;
USE trustbank;

CREATE TABLE branches (
  branch_id       VARCHAR(6)   PRIMARY KEY,
  branch_name     VARCHAR(60)  NOT NULL,
  city            VARCHAR(40)  NOT NULL,
  state           VARCHAR(40)  NOT NULL,
  ifsc_code       CHAR(11)     NOT NULL UNIQUE,
  opened_on       DATE,
  branch_manager  VARCHAR(60)
);

CREATE TABLE customers (
  customer_id     VARCHAR(8)   PRIMARY KEY,
  first_name      VARCHAR(40)  NOT NULL,
  last_name       VARCHAR(40),
  gender          CHAR(1),
  date_of_birth   DATE,
  city            VARCHAR(40),
  phone           VARCHAR(15),
  email           VARCHAR(80),
  pan_number      CHAR(10),
  customer_since  DATE,
  segment         VARCHAR(10),
  kyc_status      VARCHAR(12)
);

CREATE TABLE accounts (
  account_id      VARCHAR(12)  PRIMARY KEY,
  customer_id     VARCHAR(8)   NOT NULL,
  branch_id       VARCHAR(6)   NOT NULL,
  account_type    VARCHAR(10)  NOT NULL,
  opened_on       DATE         NOT NULL,
  status          VARCHAR(10)  NOT NULL DEFAULT 'Active',
  current_balance DECIMAL(14,2),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
  txn_id          BIGINT       PRIMARY KEY,
  account_id      VARCHAR(12)  NOT NULL,
  txn_datetime    DATETIME     NOT NULL,
  txn_type        VARCHAR(6)   NOT NULL,
  channel         VARCHAR(10)  NOT NULL,
  category        VARCHAR(20),
  amount          DECIMAL(12,2) NOT NULL,
  FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE loans (
  loan_id         VARCHAR(10)  PRIMARY KEY,
  customer_id     VARCHAR(8)   NOT NULL,
  branch_id       VARCHAR(6)   NOT NULL,
  loan_type       VARCHAR(12)  NOT NULL,
  principal       DECIMAL(14,2) NOT NULL,
  interest_rate   DECIMAL(5,2) NOT NULL,
  tenure_months   INT          NOT NULL,
  disbursed_on    DATE         NOT NULL,
  emi             DECIMAL(12,2),
  outstanding     DECIMAL(14,2),
  overdue_days    INT          DEFAULT 0,
  status          VARCHAR(10)  NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE cards (
  card_id         VARCHAR(10)  PRIMARY KEY,
  customer_id     VARCHAR(8)   NOT NULL,
  account_id      VARCHAR(12),
  card_type       VARCHAR(6)   NOT NULL,
  network         VARCHAR(12),
  issued_on       DATE,
  credit_limit    DECIMAL(12,2),
  status          VARCHAR(10),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (account_id)  REFERENCES accounts(account_id)
);
