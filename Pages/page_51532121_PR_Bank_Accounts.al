#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532121 "PR Bank Accounts"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "PR Bank Accounts";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Branches)
            {
                ApplicationArea = All;
                Image = BankAccount;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "PR Bank Branches";
                RunPageLink = "Bank Code" = field("Bank Code");
            }
            action(Import)
            {
                ApplicationArea = All;
                Caption = 'Import';
                Promoted = true;
                PromotedCategory = Category4;
                //TODO RunObject = XMLport UnknownXMLport50076;
            }
        }
    }
}

