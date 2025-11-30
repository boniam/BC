#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532406 "Pending IPRS Members List"
{
    ApplicationArea = All;
    CardPageID = "Member Application Single";
    PageType = List;
    SourceTable = "Member Application";
    //TODO SourceTableView = where("IPRS Status" = filter(Pending | Approved),
    //                         "Application Date" = filter(>= 01;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; REC."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; REC.Name)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; REC."Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field(Status; REC.Status)
                {
                    ApplicationArea = All;
                }
                field("Processed Status"; Rec."Processed Status")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}


