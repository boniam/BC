#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532293 "M-SACCO Virtual Registrations"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "M-SACCO Virtual Registrations";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Telephone No"; Rec."Telephone No")
                {
                    ApplicationArea = All;
                }
                field("Id No"; Rec."Id No")
                {
                    ApplicationArea = All;
                }
                field("Mpesa Names"; Rec."Mpesa Names")
                {
                    ApplicationArea = All;
                }
                field("IPRS Names"; Rec."IPRS Names")
                {
                    ApplicationArea = All;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field(Occupation; Rec.Occupation)
                {
                    ApplicationArea = All;
                }
                field(Citizenship; Rec.Citizenship)
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }
                field("Place Birth"; Rec."Place Birth")
                {
                    ApplicationArea = All;
                }
                field(IDisValid; Rec.IDisValid)
                {
                    ApplicationArea = All;
                }
                field("Reg Office"; Rec."Reg Office")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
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

