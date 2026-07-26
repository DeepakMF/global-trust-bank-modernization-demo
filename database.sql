CREATE TABLE account
(
    account_no INT PRIMARY KEY,
    customer_name VARCHAR(100),
    account_type VARCHAR(20),
    balance NUMERIC(10,2),
    branch_code VARCHAR(10)
);

DB2 Unload file

1001,Deepak Kumar,SB,2500.50,BR001
1002,John Smith,CA,5200.00,BR002
1003,Maria Garcia,SB,1750.75,BR001
1004,Ravi Kumar,CA,9800.00,BR003
1005,Sarah Wilson,SB,320.25,BR002