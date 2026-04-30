
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using WEB460_Bookstore.business;
namespace WEB460_Bookstore.data
{
public class UserLoginData : DataParent
{
public static void VerifyUser(Employee user)
{
String level;
SqlDataReader reader = null;
SqlCommand cmd = new SqlCommand();
cmd.CommandText = "VerifyUser";
cmd.CommandType = System.Data.CommandType.StoredProcedure;
cmd.Parameters.Add("userName", System.Data.SqlDbType.VarChar).Value =
user.UserName;
cmd.Parameters.Add("password", System.Data.SqlDbType.VarChar).Value =
user.PassWord;
try
{
getConnection();
cmd.Connection = cnn;
reader = cmd.ExecuteReader();
if (reader.HasRows)
{
while (reader.Read())
{
user.ID = (int)reader["Id"];
user.FirstName = (string)reader["firstName"];
user.LastName = (string)reader["lastName"];
user.Email = (string)reader["email"];
user.Phone = (string)reader["phone"];
user.SecurityLevel = (string)reader["securityLevel"];
user.HireDate = (DateTime)reader["hireDate"];
user.PassWord = String.Empty; //DO NOT store the password in the employee object
}
}
}
catch (Exception ex)
{
level = String.Empty;
}
finally
{
if (reader != null)
{
reader.Close();
}
}
}
}
}
