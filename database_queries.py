print("MERVE KARACA AND MÜRÜVVET EDA KOYUNCU")
import pymysql 

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student", 
database = "hospitalemergency")
cursor = connection.cursor()

print("Connection Established")


cursor.execute("SELECT * FROM Doctor WHERE Doctor_id;")

myresult=cursor.fetchall()

for x in myresult:
  print(x)
myresult=cursor.fetchall()

connection.close()
###############################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT Doctor_fullname, Department FROM Doctor WHERE Department = 'Cardiology';")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()

connection.close()
######################################################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT AVG(Numberof_employee) AS Avg_Employees FROM Intensive_care_units;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()

connection.close()
###########################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT * FROM Patient ORDER BY Age DESC;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()
connection.close()
#############################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT Gender,COUNT(*) AS Total_Patients FROM Patient GROUP BY Gender;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()
connection.close()
####################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT MAX(Age) AS Oldest_Patient FROM Patient;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()
connection.close()
#############################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
database = "hospitalemergency")
cursor = connection.cursor()

print("Connection Established")


cursor.execute("SELECT Room_id,MIN(Capacity) AS Smallest_Capacity FROM Room;")

myresult=cursor.fetchall()

for x in myresult:
  print(x)
myresult=cursor.fetchall()

connection.close()
############################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT Room_id,Room_type,Capacity FROM Room ORDER BY Capacity DESC;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()
connection.close()
##################################
import pymysql

connection = pymysql.connect(host = "localhost", port = 3306 , user ="root", passwd = "student",
 database = "hospitalemergency")
cursor = connection.cursor()


cursor.execute("SELECT COUNT(*) AS Total_Bills FROM Bill;")


myresult=cursor.fetchall()

for x in myresult:
  print(x)

myresult=cursor.fetchall()
connection.close()

