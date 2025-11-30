#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Query 51532019 "Recruited by New"
{

    elements
    {
        dataitem(Salesperson_Purchaser;"Salesperson/Purchaser")
        {
            column("Code";"Code")
            {
            }
            column(Name;Name)
            {
            }
            dataitem(Members;Members)
            {
                DataItemLink = "Recruited By"=Salesperson_Purchaser.Code;
                column(MNo;"No.")
                {
                }
                column(MName;Name)
                {
                }
                dataitem(Savings_Accounts;"Savings Accounts")
                {
                    DataItemLink = "Recruited By"=Salesperson_Purchaser.Code;
                    column(SNo;"No.")
                    {
                    }
                    column(SName;Name)
                    {
                    }
                }
            }
        }
    }
}
