#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532889 "HR Overtime List"
{
    ApplicationArea = All;
    CardPageID = "HR Overtime Card";
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HR Overtime Header";
    SourceTableView = where(Converted = const(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application Code"; Rec."Application Code")
                {
                    ApplicationArea = All;
                    Style = Attention;
                    StyleExpr = true;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                }
                field("Total Overtime Hours"; Rec."Total Overtime Hours")
                {
                    ApplicationArea = All;
                }
                field("Convert To?"; Rec."Convert To?")
                {
                    ApplicationArea = All;
                }
                field(Converted; Rec.Converted)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control6; Outlook)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        //SETFILTER(Status,'<>%1',Status::Approved);
    end;
}

