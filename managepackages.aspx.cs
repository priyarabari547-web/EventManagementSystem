using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class managepackages : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCategories();
            LoadPackages();
        }
    }
     private void LoadCategories()
    {
        
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("SELECT DISTINCT event_type FROM event_master", con);
            SqlDataReader dr = cmd.ExecuteReader();
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add("Select Category");
            while (dr.Read())
            {
                ddlCategory.Items.Add(dr["event_type"].ToString());
            }
            dr.Close();
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error loading categories: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close();
        }
    }

    // Load existing packages into GridView
    private void LoadPackages()
    {
        try
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("SELECT package_id, name, description, price, maxpeople,services,img,event_id, is_active FROM packages", con);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvPackages.DataSource = dt;
            gvPackages.DataBind();
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error loading packages: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close();
        }
    }

     //Handle Add Package Button Click
    protected void btnAddPackage_Click(object sender, EventArgs e)
    {
        try
        {
                con.Open();
                SqlCommand cmd;
                string query;
                string name = txtName.Text.Trim();
                string category = ddlCategory.SelectedItem.Text;
                decimal price = Convert.ToDecimal(txtPrice.Text);
                int maxPeople = Convert.ToInt32(txtMaxPeople.Text);
                string description = txtDescription.Text.Trim();
                bool isActive = chkActive.Checked;
                string imagePath = "Images/wedding.jpg"; // Default image
                // **🖼 Handle Image Upload**
                if (fuImage.PostedFile != null && fuImage.PostedFile.ContentLength > 0)
                {
                    string fileName = Path.GetFileName(fuImage.PostedFile.FileName);
                    string filePath = "Images/" + fileName;
                    fuImage.PostedFile.SaveAs(Server.MapPath(filePath));
                    imagePath = filePath;
                }

                int packageId;
                bool isUpdate = int.TryParse(hfPackageId.Value, out packageId) && packageId > 0;

                if (isUpdate)
                {
                    // **🛠 FIXED UPDATE QUERY**
                    query = "UPDATE packages SET name=@Name, price=@Price, maxpeople=@MaxPeople, img=@ImagePath, description=@Description, is_active=@IsActive WHERE package_id=@PackageId";
                    cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@PackageId", packageId);
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Price", price);
                    cmd.Parameters.AddWithValue("@MaxPeople", maxPeople);
                    cmd.Parameters.AddWithValue("@Description", description);
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@IsActive", isActive);

                    int updatedRows = cmd.ExecuteNonQuery();

                    if (updatedRows > 0)
                    {
                        Response.Write("<script>alert('Package updated successfully!');</script>");

                        LoadPackages(); // Refresh GridView
                        btnAddPackage.Text="Add";
                    }
                    else
                    {
                        Response.Write("<script>alert('Error: Package not updated.');</script>");
                    }
                }
                else
                {
                    

                    // **🛠 FIXED INSERT QUERY**
                    query = "INSERT INTO packages (name, description, price, maxpeople, img, is_active) VALUES (@Name, @Description, @Price, @MaxPeople, @ImagePath, @IsActive)";
                    cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Price", price);
                    cmd.Parameters.AddWithValue("@MaxPeople", maxPeople);
                    cmd.Parameters.AddWithValue("@Description", description);
                    cmd.Parameters.AddWithValue("@ImagePath", imagePath);
                    cmd.Parameters.AddWithValue("@IsActive", isActive);

                    int insertedRows = cmd.ExecuteNonQuery();

                    if (insertedRows > 0)
                    {
                        Response.Write("<script>alert('Package added successfully!');</script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Error: Package not added.');</script>");
                    }
                }

                LoadPackages(); // Refresh GridView
                ClearFields();
            
        }
        catch (Exception ex)
        {
            Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
        }
        finally
        {
            con.Close();
        }

    }

     //Clear input fields after adding a package

   
    private void ClearFields()
    {
        txtName.Text = "";
        ddlCategory.SelectedIndex = 0;
        txtPrice.Text = "";
        txtMaxPeople.Text = "";
        txtDescription.Text = "";
        chkActive.Checked = false;
        imagePreview.ImageUrl = "Images/default.png"; // Reset image preview
        
    }
    //protected void gvPackages_RowEditing(object sender, GridViewEditEventArgs e)
    //{
    //    int packageId = Convert.ToInt32(gvPackages.DataKeys[e.NewEditIndex].Value);
    //    LoadPackageData(packageId);
    //    LoadPackages();

    // }
    //protected void LoadPackageData(int packageId)
    //{
    //        con.Open();
    //        string query = "SELECT * FROM packages WHERE package_id = @PackageId";
    //        SqlCommand cmd = new SqlCommand(query, con);
    //        cmd.Parameters.AddWithValue("@PackageId", packageId);

    //        SqlDataReader reader = cmd.ExecuteReader();
    //        if (reader.Read())
    //        {
    //            hfPackageId.Value = reader["package_id"].ToString();
    //            txtName.Text = reader["name"].ToString();
    //            txtPrice.Text = reader["price"].ToString();
    //            txtMaxPeople.Text = reader["maxpeople"].ToString();
    //            txtDescription.Text = reader["description"].ToString();
    //            chkActive.Checked = Convert.ToBoolean(reader["is_active"]);

    //            btnAddPackage.Text = "Update"; // Change button text
    //        }
    //}


    protected void gvPackages_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EditPackage")
        {
            int packageId = Convert.ToInt32(e.CommandArgument);

                con.Open();
                string query = "SELECT * FROM packages WHERE package_id = @PackageId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@PackageId", packageId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    // Load data into form fields
                    hfPackageId.Value = reader["package_id"].ToString();
                    txtName.Text = reader["name"].ToString();
                    txtPrice.Text = reader["price"].ToString();
                    txtMaxPeople.Text = reader["maxpeople"].ToString();
                    txtDescription.Text = reader["description"].ToString();
                    chkActive.Checked = Convert.ToBoolean(reader["is_active"]);

                    // Change button text to "Update"
                    btnAddPackage.Text = "Update";
                }
            }
        }
    

    

    protected void gvPackages_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int packageId = Convert.ToInt32(gvPackages.DataKeys[e.RowIndex].Value);
        
            string query = "DELETE FROM packages WHERE package_id=@package_id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@package_id", packageId);
            con.Open();
            cmd.ExecuteNonQuery();
        
        LoadPackages();
    }


    protected void gvPackages_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        gvPackages.PageIndex = e.NewPageIndex;
        LoadPackages();
    }

    protected void chkIsActive_CheckedChanged(object sender, EventArgs e)
    {
        CheckBox chk = (CheckBox)sender;
        GridViewRow row = (GridViewRow)chk.NamingContainer;
        int packageId = Convert.ToInt32(gvPackages.DataKeys[row.RowIndex].Value);
        bool isActive = chk.Checked;

        string query = "UPDATE packages SET is_active = @IsActive WHERE package_id = @PackageID";

        SqlCommand cmd = new SqlCommand(query, con);
            
                cmd.Parameters.AddWithValue("@IsActive", isActive);
                cmd.Parameters.AddWithValue("@PackageID", packageId);
                con.Open();
                cmd.ExecuteNonQuery();
            
        
    }

}