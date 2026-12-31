
#ingestion -> read file

# df = pd.read_csv("transactions.csv") -> flat read

import pandas as pd

#proper reading

df = pd.read_csv(
    "transactions.csv",
    dtype={
        "TransactionId": "int32",
        "CustomerId": "int32",
        "ProductId": "int32",
        "Quantity": "Int32",
        "PaymentMode": "string"
    },
    parse_dates=["TransactionDate"]
)
# int[cant handle null] , Int [handle null]

# Quality of data

print(df.isnull().sum())
print(df.duplicated().sum())
print(df[df['Quantity'] <0])
print(df['PaymentMode'].unique())


# print(df)
# print(df.info)
# print(df.shape)
# print(df.describe())
# print(df.dtypes)
