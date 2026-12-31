
import pandas as pd

# data = {
#     "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Rahul", "Arjun"],
#     "Age": [22, None, 24, 23, 22, 25],
#     "Marks": [85, 90, None, 95, 85, 80],
#     "City": [" hyderabad ", "MUMBAI", "chennai",
#              None, " hyderabad ", "pune"]
# }

# df = pd.DataFrame(data)

# print(df.isnull())
# print(df.isnull().sum())
# print(df[df.isnull().any(axis=1)])

#filling out

# df['Age'] = df['Age'].fillna(25)
# df['Marks'] = df['Marks'].fillna(0)
# df['City'] = df['City'].fillna("Unknown")
# df['Marks'] = df['Marks'].fillna(df['Marks'].mean())
# df['Age'] = df['Age'].fillna(df['Age'].median())
# df['City'] = df['City'].fillna(df['City'].mode()[0])
# print(df)

#remove the values

# result = df.dropna()
# print(result)
# result = df.dropna(how="all")
# result = df.dropna(axis=0)
# print(df.dropna(subset=['Age','Marks']))
# print(result)

#duplicates

# print(df.duplicated()) # identify the duplicate
# print(df.duplicated().sum())
# print(df[df.duplicated()]) #display the duplicate
# df = df.drop_duplicates()
# df = df.drop_duplicates(subset=["Name"])
# df = df.drop_duplicates(keep=False)
# print(df)

# print(df.dtypes)
# df['Age'] = df['Age'].fillna(0).astype('int')
# df['Marks'] = df['Marks'].astype('float')
# df['City'] = df['City'].astype('str').str.strip()
# df['City'] = df['City'].str.title()
# df['Name'] = df['Name'].astype('str').str.strip().str.upper()
# df['City'] = df['City'].replace({'Hyderabad':"HYD",'Mumbai':"MUM",'Chennai':'CHE','Pune':'PUNE'})
# print(df.dtypes)
# print(df)
