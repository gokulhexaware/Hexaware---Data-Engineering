
import pandas as pd


# marks = pd.Series([85,90,75,95,80],[0,1,2,3,4])
# print(marks)
# print(marks.loc[marks>75])
# print(marks.sum())
# print(marks.mean())
# print(marks.max())
# print(marks.min())
# print(marks.count())

# data = {
#     'id' :[1,2,3,4,5],
#     'name':['sri','ram','sriram','sara','shri'],
#     'age':[18,19,20,21,22]
# }
#
# df = pd.DataFrame(data)
# print(df)
#
# df = pd.read_csv('employees.csv', index_col=0)
# print(df)

# marks = pd.Series([85,90,95,100],['Rahul','ahmed','priya','sneha'])
# print(marks)
# print(marks['Rahul'])

#Bronze -- raw data -- excel sheets , csv files , txt files , json
#silver -- ETL -- Extract Transform Load -- all about Transformation
#gold -- generate reports

# import pandas as pd

data = {
    "ProductId": [1, 2, 3, 4, 5],
    "ProductName": [
        "Laptop",
        "Mouse",
        "Keyboard",
        "Monitor",
        "Headphones"
    ],
    "Price": [65000, 800, 1500, 12000, 2500],
    "Stock": [10, 50, 25, 15, 30]
}

df = pd.DataFrame(data)


# print(df) -> return table
# print(df.head(2)) # return top 2 record
# print(df.tail(2)) # return bottom 2 record
# print(df.describe()) # return min, max,avg,count.etc..
# print(df.info)
# print(df.columns) # column names
# print(df.dtypes) # column name with dtype

# print(df['ProductId']) #specific column

# Accessing
# print(df.iloc[0:3])
# print(df.iloc[0])
# print(df.loc[0])
# print(df.loc[0:3,['ProductId','ProductName']])
