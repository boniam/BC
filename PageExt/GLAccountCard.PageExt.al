#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532064 pageextension70000005 extends "G/L Account Card"
{
    layout
    {
        addafter("No.")
        {
            //TODO field("No. 2"; Rec."No. 2")
            // {
            //     ApplicationArea = All;
            //     Caption = 'Old Account No';
            // }
        }
        addafter("Direct Posting")
        {
            field(Bills; rec.Bills)
            {
                ApplicationArea = All;
            }
        }
        addafter("Omit Default Descr. in Jnl.")
        {
            field("Budget Controlled"; rec."Budget Controlled")
            {
                ApplicationArea = All;
            }
            field("Expense Code"; rec."Expense Code")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        UserSetup: Record "User Setup";


    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
       UserSetup.RESET;
       UserSetup.SETRANGE(UserSetup."User ID",USERID);
       UserSetup.SETRANGE(UserSetup."Can Edit Chart of Accounts",FALSE);
     IF  UserSetup.FIND('-') THEN BEGIN
    CurrPage.EDITABLE:=FALSE;
    END;
    // CurrPage.EDITABLE:=FALSE;
    */
    //end;


    //Unsupported feature: Code Insertion on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //begin
    /*
       UserSetup.RESET;
       UserSetup.SETRANGE(UserSetup."User ID",USERID);
       UserSetup.SETRANGE(UserSetup."Can Edit Chart of Accounts",FALSE);
     IF  UserSetup.FIND('-') THEN BEGIN
    ERROR('You Can Not Modify this.');
    END;
    */
    //end;
}
