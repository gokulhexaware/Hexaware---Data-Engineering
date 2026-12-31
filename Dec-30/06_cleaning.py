
import pandas as pd

# employees = pd.DataFrame({
#     "EmployeeId": [1, 2, 3, 4, 5],
#     "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Arjun"],
#     "DeptId": [101, 102, 101, 103, 105]
# })
#
# departments = pd.DataFrame({
#     "DeptId": [101, 102, 103, 104],
#     "Department": ["IT", "HR", "Finance", "Marketing"]
# })
#
# print(employees)
# print(departments)

#how -> inner,outer,left,right,cross
# result = pd.merge(employees,departments,on='DeptId',how='outer',indicator=True)
# print(result)
# Emp with no department
# print(result[result['_merge'] == 'left_only'])
# Department with no employee
# print(result[result['_merge']=='right_only'])
# Emp have department and dep have emp
# print(result[result['_merge']=='both'])

# batch1 = pd.DataFrame({
#     "Id": [1, 2],
#     "Name": ["Rahul", "Ahmed"]
# })
#
# batch2 = pd.DataFrame({
#     "Id": [3, 4],
#     "Name": ["Priya", "Sneha"]
# })
#
# result = pd.concat(
#     [batch1, batch2]
# )
#
# print(result)

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha",
             "Arjun", "Kiran", "Divya", "Rohan"],

    "Department": ["IT", "HR", "IT", "Finance",
                   "HR", "IT", "Finance", "HR"],

    "City": ["Hyderabad", "Mumbai", "Mumbai", "Hyderabad",
             "Hyderabad", "Mumbai", "Mumbai", "Mumbai"],

    "Salary": [50000, 40000, 70000, 60000,
               35000, 80000, 65000, 45000]
}

df = pd.DataFrame(data)
# print(df)
print()

# Aggregate function
# print('Minimum:',df['Salary'].min())
# print('Maximum:',df['Salary'].max())
# print('Average:',df['Salary'].mean())
# print('Median:',df['Salary'].median())
# print('Length:',df['Salary'].count())
# print('Total:',df['Salary'].sum())
#
# print()

#group by
# print(df.groupby(['Salary', 'City']).size())
# print(df.groupby(['Department','City'])['Salary'].sum())
# print(df.groupby('Department').count())
# print(df.groupby(['Department']).max())
# print(df.groupby(['Department',]).min())
# print(df.groupby(['Department',]).agg(['sum','min','max']))

# named aggregation

# print(df.groupby(['Department','City']).agg(TotalSalary=('Salary','sum'),AverageSalary=('Salary','mean'),HighestSalary=('Salary','max'),EmployeeCount=('Name','count')))

# SQL
# SELECT Department,Sum(Salary)
# From Employees
# Group By Department
# Having Sum(Salary) > 120000;

#pandas

# result = df.groupby('Department',as_index=False).agg(TotalSalary=('Salary','sum'))
#
# result = result[result['TotalSalary']>120000]
# print(result)

# df['DepartmentTotal']=df.groupby('Department')['Salary'].transform('sum')
# print(df)
