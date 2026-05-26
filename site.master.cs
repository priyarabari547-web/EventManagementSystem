using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class site : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            if (Session["UserID"] != null) // Check if the user is logged in
            {
                loggedOutMenu.Style["display"] = "none";  // Hide guest menu
                loggedInMenu.Style["display"] = "flex";   // Show user menu
            }
            else
            {
                loggedOutMenu.Style["display"] = "flex";  // Show guest menu
                loggedInMenu.Style["display"] = "none";  // Hide user menu
            }
        }
    }
   
    
}
