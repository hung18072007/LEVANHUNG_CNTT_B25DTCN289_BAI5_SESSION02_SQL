USE B5;
CREATE TABLE Wallets (
    wallet_id INT PRIMARY KEY,
    user_id INT NOT NULL,                  
    balance DECIMAL(18, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT CHK_Balance_NonNegative CHECK (balance >= 0)
);
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    wallet_id INT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    amount DECIMAL(18, 2) NOT NULL,
    transaction_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending', 
	FOREIGN KEY (wallet_id) REFERENCES Wallets(wallet_id)
);