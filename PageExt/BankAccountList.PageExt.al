#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532206 pageextension70000078 extends "Bank Account List"
{
    Editable = true;

    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Bank Account List"(Page 371)".

    layout
    {
        addafter(Name)
        {
            field(Control13; Rec.Balance)
            {
                ApplicationArea = All;
            }
        }
        addafter("Bank Account No.")
        {
            field("Bank Type"; rec."Bank Type")
            {
                ApplicationArea = All;
            }
            field("Responsibility Center"; rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        UserSetup: Record "User Setup";


    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
    UserSetup.RESET;
    UserSetup.SETRANGE("User ID",USERID);
    IF UserSetup.FIND('-') THEN BEGIN
      IF UserSetup."View Banks"=FALSE THEN SETFILTER("No.",'%1..%2','TELL0001','TELL0021');
      END;
    */
    //end;
}
