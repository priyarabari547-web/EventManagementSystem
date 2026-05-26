using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using System.Web.UI.WebControls;

public partial class admin : System.Web.UI.Page
{
    string connString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
       
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDashboardData();
            LoadUserTable();
            LoadEventTable();
        }
    }
    private void LoadDashboardData()
    {
        using (SqlConnection conn = new SqlConnection(connString))
        {
            conn.Open();
            lblTotalUsers.Text = new SqlCommand("SELECT COUNT(*) FROM user_master", conn).ExecuteScalar().ToString();
            lblTotalEvents.Text = new SqlCommand("SELECT COUNT(*) FROM event_master", conn).ExecuteScalar().ToString();
            lblTotalPackages.Text = new SqlCommand("SELECT COUNT(*) FROM packages", conn).ExecuteScalar().ToString();
            LblTotalBookings.Text = new SqlCommand("SELECT COUNT(*) FROM booking", conn).ExecuteScalar().ToString();
            lblTotalPayments.Text = new SqlCommand("SELECT COUNT(*) FROM payments", conn).ExecuteScalar().ToString();
        }
    }

    private void LoadUserTable()
    {
        using (SqlConnection conn = new SqlConnection(connString))
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT User_id, Email_id, contact_no, city, Reg_date FROM user_master ORDER BY Reg_date DESC", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }
    }

    private void LoadEventTable()
    {
        using (SqlConnection conn = new SqlConnection(connString))
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT event_id, event_name, event_type FROM event_master ORDER BY event_id ASC", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvEvents.DataSource = dt;
            gvEvents.DataBind();
        }
    }
}