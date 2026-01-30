from bottle import *
from sqlite3 import *

def set_up():
	con=connect("student.db")
	sql="create table if not exists student(rno int primary key,name text,marks1 int,marks2 int,marks3 int)"
	cursor=con.cursor()
	cursor.execute(sql)
	con.commit()
set_up()

application=Bottle()

@application.route("/")
def home():
	return template("home")

@application.route("/view",method=["GET","POST"])
def view():
	con=connect("student.db")
	sql="select * from student"
	cursor=con.cursor()
	cursor.execute(sql)
	data=cursor.fetchall()
	return template("view",msg=data)

@application.route("/add",method=["GET","POST"])
def add():
	if request.method=="POST":
		rno=int(request.forms.get("rno"))
		name=request.forms.get("name")
		m1=int(request.forms.get("m1"))
		m2=int(request.forms.get("m2"))
		m3=int(request.forms.get("m3"))
		con=connect("student.db")
		sql="insert into student values(?,?,?,?,?)"
		cursor=con.cursor()
		try:
			cursor.execute(sql,(rno,name,m1,m2,m3))
			con.commit()
			return template("add",msg="Record Is Created")	
		except Exception as e:
			con.rollback()
			return template("add",msg="Issue Roll No Is Not Unique")
	else:
		return template("add",msg="")


@application.route("/update", method=["GET", "POST"])
def update():
	msg = ""
	student = None

	if request.method == "POST":
		rno = request.forms.get("rno")

		if "search" in request.forms:
			con = connect("student.db")
			cursor = con.cursor()
			cursor.execute("select * from student where rno = ?", (rno,))
			student = cursor.fetchone()
			con.close()
			if not student:
				msg = f" Roll No {rno} Does Not Found"
		
		elif "update" in request.forms:
			try:
				name = request.forms.get("name")
				m1 = int(request.forms.get("m1"))
				m2 = int(request.forms.get("m2"))
				m3 = int(request.forms.get("m3"))

				con = connect("student.db")
				cursor = con.cursor()
				cursor.execute("update student set name=?, marks1=?, marks2=?, marks3=? where rno=?", (name, m1, m2, m3, rno))
				con.commit()
				con.close()
				msg = f"Roll No {rno}  Updated Successfully"
			except:
				msg = "Failed To Update Record"

	return template("update", student=student, msg=msg)


@application.route("/delete", method=["GET", "POST"])
def delete_form():
	msg = ""
	if request.method == "POST":
		try:
			rno = int(request.forms.get("rno"))
			con = connect("student.db")
			cursor = con.cursor()
			cursor.execute("select * from student where rno = ?", (rno,))
			record = cursor.fetchone()
			if record:
				cursor.execute("delete from student where rno = ?", (rno,))
				con.commit()
				msg = f"Roll No {rno} Record Is  Deleted"
			else:
				msg = f"Roll No {rno} Record Does Not Exist"
			con.close()
		except:
			msg = "Invalid Input Or Database Error"
	return template("delete_form", msg=msg)

run(application,host="localhost",port="4050",debug=True,reloader=True)