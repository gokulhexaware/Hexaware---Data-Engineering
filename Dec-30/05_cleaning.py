
import pandas as pd
from pandas.core.dtypes import astype

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Arjun"],
    "Department": ["IT", "HR", "IT", "Finance", "HR"],
    "Salary": [50000, 40000, 70000, 60000, 35000],
    "Experience": [3, 2, 6, 5, 1]
}

df = pd.DataFrame(data)

# print(df)
# comparision
# print(df[df['Salary'] > 5000])
# print()
# print(df[df['Department'] == 'IT'])
# print()

# logical operators
# print(df[(df['Salary'] > 40000) & (df['Experience'] > 3)])
# print()
# print(df[(df['Department'] == 'IT') | (df['Department'] == 'HR')])

# print(df[df['Department'].isin(["IT", "HR", "Finance", "HR"])])
# print(df.query("Department==IT and Department==HR"))
# print(df.sort_values(['Salary','Experience'],ascending=[False,True]))
# print(df.sort_values(('Salary','Experience')))
# print(df.nlargest(3,'Salary'))
# print(df.nsmallest(3,'Salary'))
# print(df[df["Salary"].between(40000, 60000)])
# print(df)
# print()
# df['Annual Salary'] = df['Salary']*12
# df['Bonus'] = df['Salary']*0.10
# df['Total Salary'] = df['Annual Salary'] + df['Bonus']
# print(df)

# def classify(exp):
#     if exp >= 5:
#         return "Senior"
#     elif exp >= 3:
#         return "Mid Level"
#     else:
#         return "Junior"
#
# df["Designation"] = df["Experience"].apply(classify)
#
# print(df)

#inline funnction/lamda
# df["Grade"] = df["Salary"].apply(
#     lambda x: "A" if x >= 60000 else "B"
# )
#
# print(df)

# departments = {
#     "IT": "Information Technology",
#     "HR": "Human Resources",
#     "Finance": "Finance and Accounts"
# }
#
# df["Department"] = df["Department"].map(departments)
#
# print(df[["Name", "Department"]])

managers = {
    "IT": "David",
    "HR": "Sarah",
    "Finance": "Michael"
}

df["Manager"] = df["Department"].map(managers)

locations = {
    "IT": "Hyderabad",
    "HR": "Mumbai",
    "Finance": "Bangalore"
}

df["Location"] = df["Department"].map(locations)

print(df[["Name", "Department", "Manager", "Location"]])
