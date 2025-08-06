using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WebApplication415
{
    public partial class WebFormShop : System.Web.UI.Page
    {

        static double totalAmount;

        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["Role"] == null)
            {
                Response.Redirect("Default.aspx");
            }

            if (!IsPostBack)
            {
                GenerateSalesID();
            }
        }

        void GenerateSalesID()
        {
            string hexTicks = DateTime.Now.Ticks.ToString("X");
            lblSalesID.Text = hexTicks.Substring(hexTicks.Length - 15, 9);
            lblDateTime.Text = DateTime.Now.ToString();
        }

        protected void GridViewItems_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblItemID.Text = GridViewItems.SelectedRow.Cells[1].Text;
            lblItemTitle.Text = GridViewItems.SelectedRow.Cells[2].Text;
            lblItemPrice.Text = GridViewItems.SelectedRow.Cells[3].Text;
        }

        void SalesAddItem()
        {
            // Create connection
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnShop"].ConnectionString);

            // Create command object with Stored Procedure name
            SqlCommand cmd = new SqlCommand("spSalesAddItem", conn);

            // Set command object for stored procedure execution
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@salesid", lblSalesID.Text);
            cmd.Parameters.AddWithValue("@itemid", lblItemID.Text);
            cmd.Parameters.AddWithValue("@quantity", txtQuantity.Text);

            // This one to get USER'S ID from session cuz need to put in Sales table
            int userId = Convert.ToInt32(Session["UserId"]);
            cmd.Parameters.AddWithValue("@userid", userId);

            try
            {
                // Open connection
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                lblMessage1.Text = ex.Message;
            }
            finally
            {
                conn.Close();
            }

            txtQuantity.Text = "1";
        }

        void SalesGetTotalAmount()
        {
            // Create connection
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnShop"].ConnectionString);

            // Create command object with Stored Procedure name
            SqlCommand cmd = new SqlCommand("spSalesGetTotalAmount", conn);

            // Set command object for stored procedure execution
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@salesid", lblSalesID.Text);

            try
            {
                // Open connection
                conn.Open();
                totalAmount = (double)cmd.ExecuteScalar();
                lblTotalAmountCart.Text = totalAmount.ToString("c2");
            }
            catch (SqlException ex)
            {
                lblMessage2.Text = ex.Message;
            }
            finally
            {
                conn.Close();
            }
        }

        void SalesConfirm()
        {
            // Create connection
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnShop"].ConnectionString);

            // Create command object with Stored Procedure name
            SqlCommand cmd = new SqlCommand("spSalesConfirm", conn);

            // Set command object for stored procedure execution
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@salesid", lblSalesID.Text);

            try
            {
                // Open connection
                conn.Open();
                cmd.ExecuteNonQuery();
                lblMessage2.Text = "Sales confirmed!";
            }
            catch (SqlException ex)
            {
                lblMessage2.Text = ex.Message;
            }
            finally
            {
                conn.Close();
            }

            txtQuantity.Text = "1";
        }

        void DisplayInvoice()
        {
            double serviceTax, amountAfterTax, amountRounded, rounding;
            serviceTax = totalAmount * 0.06;
            amountAfterTax = totalAmount + serviceTax;
            amountRounded = Math.Round((amountAfterTax) / 0.05) * 0.05;
            rounding = amountRounded - amountAfterTax;

            lblTotalAmount.Text = "Total amount:\n" + totalAmount.ToString("c2");
            lblServiceTax.Text = "Service tax (6%):\n" + serviceTax.ToString("c2");
            lblAmountAfterTax.Text = "Amount after tax:\n" + amountAfterTax.ToString("c2");
            lblRounding.Text = "Rounding:\n" + rounding.ToString("c2");
            lblAmountRounded.Text = "Amount to pay:\n" + amountRounded.ToString("c2");
        }

        void ClearAll()
        {
            lblItemID.Text = "";
            lblItemTitle.Text = "";
            lblItemPrice.Text = "";
            lblTotalAmountCart.Text = "RM0.00";
            lblTotalAmount.Text = "";
            lblServiceTax.Text = "";
            lblAmountAfterTax.Text = "";
            lblRounding.Text = "";
            lblAmountRounded.Text = "";
            lblMessage1.Text = "";
            lblMessage2.Text = "";
        }

        void SalesRemoveNotConfirmed()
        {
            // Create connection
            SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnShop"].ConnectionString);

            // Create command object with Stored Procedure name
            SqlCommand cmd = new SqlCommand("spSalesRemoveNotConfirmed", conn);

            // Set command object for stored procedure execution
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@salesid", lblSalesID.Text);

            try
            {
                // Open connection
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            catch (SqlException ex)
            {
                lblMessage2.Text = ex.Message;
            }
            finally
            {
                conn.Close();
            }
        }


        protected void btnAddItem_Click(object sender, EventArgs e)
        {
            SalesAddItem();
            GridViewCart.DataBind();
            SalesGetTotalAmount();
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewItems.PageIndex = 0;
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            SalesConfirm();
            DisplayInvoice();
        }

        protected void btnNewSales_Click(object sender, EventArgs e)
        {
            ClearAll();
            GenerateSalesID();
            ddlCategory.DataBind();
            GridViewItems.PageIndex = 0;
            GridViewItems.DataBind();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            SalesRemoveNotConfirmed();
            ClearAll();
            GenerateSalesID();
            ddlCategory.DataBind();
            GridViewItems.PageIndex = 0;
            GridViewItems.DataBind();
        }
    }
}