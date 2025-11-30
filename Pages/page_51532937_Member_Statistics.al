#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532937 "Member Statistics"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = Members;

    layout
    {
        area(content)
        {
            group(Control2)
            {
                part(Control4;"Savings Statistics")
                {
                    SubPageLink = "Member No."=field("No.");
                }
                part(Control5;"Credit Statistics")
                {
                    SubPageLink = "Member No."=field("No.");
                }
                part(Control8;"Loans Statistics")
                {
                    SubPageLink = "Member No."=field("No.");
                }
                part(Control3;"Signatories List")
                {
                    SubPageLink = "Member No."=field("No.");
                }
            }
        }
        area(factboxes)
        {
            part(Control7;"Credit Statistics FactBox")
            {
                SubPageLink = "Member No."=field("No.");
                Visible = false;
            }
            part(Control9;"Member Statistics FactBox")
            {
                SubPageLink = "No."=field("No.");
            }
        }
    }

    actions
    {
    }

    var
        UserSetup: Record "User Setup";
}

