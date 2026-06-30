using System;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.Sql;
using System.Data.SqlClient;
using System.Configuration;


public partial class User_Profile : System.Web.UI.Page
{
    CONSTR C = new CONSTR();
   
    protected void Page_Load(object sender, EventArgs e)
    {
        int kind = int.Parse(Request.Cookies["ukind"].Value.ToString());
        if (kind == 0)
        {
            Button10.Visible = false;
        }
        else
        {
            Button10.Visible = true;
        }
        
    }

    protected void Button9_Click(object sender, System.EventArgs e)
    {
        if (TextBox6.Text == Request.Cookies["pa"].Value.ToString())
        {
            SqlCommand cmd = new SqlCommand("update [All_users] set [Pass] = '" + TextBox7.Text + "' WHERE User_Id =" + Request.Cookies["uid"].Value, C.con);
            C.con.Open();
            cmd.ExecuteNonQuery();
            C.con.Close();
            Response.Cookies.Add(new HttpCookie("pa", Server.UrlEncode(TextBox7.Text)));
            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", "alert('Password Updated Successfully ');", true);

        }
        else
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", "alert('you entered Wrong Password');", true);
        }
    }
    protected void DetailsView1_ItemUpdated(object sender, DetailsViewUpdatedEventArgs e)
    {
        int ukind = 0;
        string eemail = "";
        string name = "";
        {
            C.con.Open();
            SqlCommand cmd = new SqlCommand(@"select * from All_users where User_Id =" + Request.Cookies["uid"].Value, C.con);
            cmd.Parameters.AddWithValue("@id", '0');
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.HasRows)
            {

                ukind = -1;
                while (dr.Read())
                {
                    name = dr.GetString(4);
                    eemail = dr.GetString(1);
                    ukind = dr.GetInt32(3);

                }
                dr.Close();
                C.con.Close();

            }
        }
        Response.Cookies.Add(new HttpCookie("usname", Server.UrlEncode(name)));
        Response.Cookies.Add(new HttpCookie("eemail", Server.UrlEncode(eemail)));

        ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", "alert('User data Updated Successfully ');", true);



    }

    protected void DetailsView1_ModeChanged(object sender, System.EventArgs e)
    {

    }
    protected void DetailsView1_ItemUpdating1(object sender, DetailsViewUpdateEventArgs e)
    {
        C.con.Open();
        SqlCommand cmd = new SqlCommand(@"select * from All_users where Email = @username", C.con);

        cmd.Parameters.AddWithValue("@username", e.NewValues["Email"]);
        SqlDataReader dr = cmd.ExecuteReader();
        if (dr.HasRows && e.NewValues["Email"].ToString() != Server.UrlDecode(Request.Cookies["eemail"].Value.ToString()))
        {
            e.Cancel = true;
            ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", "alert('Email is already exist');", true);
        }
        C.con.Close();

    }
    protected void Button10_Click(object sender, System.EventArgs e)
    {
        C.con.Open();
        SqlCommand cmd = new SqlCommand(@"Delete  All_users where User_Id =" + Request.Cookies["uid"].Value, C.con);
        cmd.ExecuteNonQuery();
        C.con.Close();
        ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", "alert('Account Deleted');", true);
        Response.Redirect("MainHome.aspx");
        
    }
}