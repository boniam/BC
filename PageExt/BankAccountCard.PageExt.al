#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532205 pageextension70000077 extends "Bank Account Card"
{

    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Bank Account Card"(Page 370)".

    layout
    {
        addafter(Contact)
        {
            //TODO field("Bank No."; "Bank No.")
            // {
            //     ApplicationArea = All;
            // }
        }
        addafter("Balance (LCY)")
        {
            field("Debit Amount"; Rec."Debit Amount")
            {
                ApplicationArea = All;
            }
            field("Credit Amount"; Rec."Credit Amount")
            {
                ApplicationArea = All;
            }
            field("Date Filter"; Rec."Date Filter")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("Bank Type"; rec."Bank Type")
            {
                ApplicationArea = All;
            }
            field("Responsibility Center"; rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
            field("Teller Type"; rec."Teller Type")
            {
                 ApplicationArea = All;
            }
            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
        }
        addafter(Iban)
        {
            field("Reconciliation Type"; rec."Reconciliation Type")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        UserSetup: Record "User Setup";


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF NOT MapMgt.TestSetup THEN
      MapPointVisible := FALSE;
    ContactActionVisible := Contact.READPERMISSION;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
       UserSetup.RESET;
       UserSetup.SETRANGE(UserSetup."User ID",USERID);
       UserSetup.SETRANGE(UserSetup."Can Edit Bank",FALSE);
     IF  UserSetup.FIND('-') THEN BEGIN
    CurrPage.EDITABLE:=FALSE;
    END;
    */
    //end;
}
