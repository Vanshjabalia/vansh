using System;

namespace VotingSystem
{
    public partial class Vote : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Application["BJP"] == null)
            {
                Application["BJP"] = 0;
                Application["INC"] = 0;
                Application["AAP"] = 0;
                Application["NONE"] = 0;
            }
        }

        protected void btnVote_Click(object sender, EventArgs e)
        {


            if (rBJP.Checked)
            {
                Application["BJP"] = (int)Application["BJP"] + 1;
            }
            if (rINC.Checked)
            {
                Application["INC"] = (int)Application["INC"] + 1;
            }
            if (rAAP.Checked)
            {
                Application["AAP"] = (int)Application["AAP"] + 1;
            }
            if (rNone.Checked)
            {
                Application["NONE"] = (int)Application["NONE"] + 1;
            }

            lblMessage.Text = "Your vote has been submitted successfully!";
            lblMessage.Style["color"] = "Green";
        }
    }
}

