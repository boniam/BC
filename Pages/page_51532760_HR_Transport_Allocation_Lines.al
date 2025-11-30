#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532760 "HR Transport Allocation Lines"
{
    PageType = ListPart;
    SourceTable = "HR Transport Allocation Lines";
    SourceTableView = sorting("Allocation No", "Requisition No");

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Passenger's Full Name"; Rec."Passenger's Full Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(From; Rec.From)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Destination; Rec.Destination)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

