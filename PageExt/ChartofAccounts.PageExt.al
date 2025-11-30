#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532062 pageextension70000004 extends "Chart of Accounts"
{
    layout
    {
        addafter("No.")
        {
            // field("No. 2"; Rec."No. 2")
            // {
            //TODO     ApplicationArea = All;
            //     Caption = 'Old Account No';
            // }
        }
        addafter("Direct Posting")
        {
            // field(Bills; Bills)
            // {
            //     ApplicationArea = All;
            // }
        }
        addafter("Net Change")
        {
            field("Budgeted Amount"; Rec."Budgeted Amount")
            {
                ApplicationArea = All;
            }
            //TODO field("Debit Amount"; Rec."Debit Amount")
            // {
            //     ApplicationArea = All;
            // }
            // field("Credit Amount"; Rec."Credit Amount")
            // {
            //     ApplicationArea = All;
            // }
        }
        addafter("Default Deferral Template Code")
        {
            // field("Expense Code"; "Expense Code")
            // {
            //TODO     ApplicationArea = All;
            // }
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
      IF UserSetup."View journal"=FALSE THEN ERROR('You do not have permision to view this page');
      END;
    */
    //end;
}
