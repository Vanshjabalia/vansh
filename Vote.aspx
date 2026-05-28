<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Vote.aspx.cs" Inherits="VotingSystem.Vote" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Indian Online Voting System</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial;
            background-image: url('Images/tiranga.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
        }

        .container {
            width: 750px;
            margin: 40px auto;
            background: rgba(255, 255, 255, 0.88);
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.2);
        }

        .title {
            text-align: center;
            font-size: 32px;
            margin-bottom: 20px;
            font-weight: bold;
            color: #333;
        }

        .candidate-box {
            display: flex;
            align-items: center;
            background: #ffffff;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 16px;
            border: 1px solid #ccc;
        }

        .candidate-box img.photo {
            width: 120px;
            height: 120px;
            border-radius: 10px;
            margin-right: 12px;
            border: 2px solid #ddd;
        }

        .candidate-name {
            font-size: 20px;
            font-weight: bold;
            color: #222;
        }

        .vote-btn {
            width: 100%;
            padding: 14px;
            font-size: 20px;
            border: none;
            background: #0078ff;
            color: white;
            border-radius: 10px;
            margin-top: 20px;
            cursor: pointer;
        }

        .vote-btn:hover {
            background: #005fcc;
        }

        .msg {
            text-align: center;
            font-size: 20px;
            margin-top: 12px;
            font-weight: bold;
        }
    </style>

</head>

<body>
    <form id="form1" runat="server">
        <div class="container">

            <h2 class="title">INDIAN ONLINE VOTING SYSTEM</h2>

            <!-- BJP -->
 <div class="candidate-box">
                <img src='Images/bjp-logo.png' class="photo" />
                <div>
                    <div class="candidate-name">BJP (Bharatiya Janata Party)</div>
                    <asp:RadioButton ID="rBJP" runat="server" GroupName="grp" Text=" Vote for BJP" />
                </div>
            </div>

            <!-- INC -->
            <div class="candidate-box">
                <img src='Images/inc-logo.jpg' class="photo" />
                <div>
                    <div class="candidate-name">INC (Indian National Congress)</div>
                    <asp:RadioButton ID="rINC" runat="server" GroupName="grp" Text=" Vote for INC" />
                </div>
            </div>

            <!-- AAP -->
            <div class="candidate-box">
                <img src='Images/aap-logo.jpg' class="photo" />
                <div>
                    <div class="candidate-name">AAP (Aam Aadmi Party)</div>
                    <asp:RadioButton ID="rAAP" runat="server" GroupName="grp" Text=" Vote for AAP" />
                </div>
            </div>

            <!-- NOTA -->
            <div class="candidate-box">
                <img src='Images/nota.jpg' class="photo" />
                <div>
                    <div class="candidate-name">None of the Above (NOTA)</div>
                    <asp:RadioButton ID="rNone" runat="server" GroupName="grp" Text=" Vote None / NOTA" />
                </div>
            </div>

            <asp:Button ID="btnVote" runat="server" Text="Submit Vote" CssClass="vote-btn" OnClick="btnVote_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="msg"></asp:Label>

        </div>
    </form>
</body>
</html>