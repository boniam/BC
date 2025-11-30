#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532199 "Virtual Registrations List"
{
    CardPageID = "Virtual Registrations Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agency Virtual Registrations";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'General';
                field("ID/Passport"; Rec."ID/Passport")
                {
                    ApplicationArea = All;
                }
                field(Msisdn; Rec.Msisdn)
                {
                    ApplicationArea = All;
                }
                field("Full Names"; Rec."Full Names")
                {
                    ApplicationArea = All;
                }
                field("Mpesa Names"; Rec."Mpesa Names")
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }
                field("IPRS Date Of Birth"; Rec."IPRS Date Of Birth")
                {
                    ApplicationArea = All;
                }
                field(Citizenship; Rec.Citizenship)
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field(IsVirtual; Rec.IsVirtual)
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnDeleteRecord(): Boolean
    begin
        if Rec.IsVirtual = true then
            Error('Processed Record Can not Be Deleted!');
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if Rec.IsVirtual = true then
            Error('This Record Can not Be Modified!');
    end;

    var
        //TODO ByteOne: Array[3] of Byte;;
        // ByteTwo: Array[3] of Byte;;
        // ByteThree: Array[3] of Byte;;
        // Convert: dotnet Convert;
        MemoryStreamOne: JsonArray;
        MemoryStreamTwo: JsonArray;
        MemoryStreamThree: JsonArray;
}

