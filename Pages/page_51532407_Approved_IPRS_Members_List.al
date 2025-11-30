#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532407 "Approved IPRS Members List"
{
    CardPageID = "Member Application Single";
    PageType = List;
    SourceTable = "Member Application";
    //TODO SourceTableView = where("IPRS Status" = const(Approved),
    //                         "Application Date" = filter(>= 12;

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
                field("IPRS Status"; Rec."IPRS Status")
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


