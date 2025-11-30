#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532088 pageextension70000017 extends "General Journal"
{
    layout
    {

        //Unsupported feature: Property Insertion (GroupType) on ""Account Name"(Control 1900545301)".


        //Unsupported feature: Property Insertion (GroupType) on "Control1902759701(Control 1902759701)".


        //Unsupported feature: Property Deletion (Visible) on ""Debit Amount"(Control 1000)".


        //Unsupported feature: Property Deletion (Visible) on ""Credit Amount"(Control 1001)".

        addafter("Payer Information")
        {
            field("Transaction Type"; rec."Transaction Type")
            {
                ApplicationArea = All;
            }
            field("Loan No"; rec."Loan No")
            {
                ApplicationArea = All;
            }
        }
        moveafter("Payer Information"; "Debit Amount")
        moveafter("Credit Amount"; Amount)
    }
    actions
    {

        //Unsupported feature: Property Insertion (Image) on ""Request Approval"(Action 64)".



        //Unsupported feature: Code Modification on ""Test Report"(Action 49).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ReportPrint.PrintGenJnlLine(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CheckUserBatchAttached();
        ReportPrint.PrintGenJnlLine(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on "Post(Action 50).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",Rec);
        CurrentJnlBatchName := GETRANGEMAX("Journal Batch Name");
        CurrPage.UPDATE(FALSE);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
         IF Gnjline."Journal Batch Name"<>'SALARIES' THEN BEGIN
           REPEAT
           IF Gnjline."Account Type"<>Gnjline."Account Type"::Savings THEN
            IF UserSetup.GET(USERID) THEN BEGIN
            Gnjline."Shortcut Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
            Gnjline."Shortcut Dimension 2 Code" := UserSetup."Global Dimension 2 Code";
            Gnjline.MODIFY;

            END ELSE BEGIN
            IF Account.GET(Gnjline."Account No.") THEN
             Gnjline."Shortcut Dimension 1 Code":= Account."Global Dimension 1 Code";
             Gnjline."Shortcut Dimension 2 Code":=Account."Global Dimension 2 Code";
            END;
            UNTIL Gnjline.NEXT=0;
        END;
        END;
        //FOR SALARIES/PAYROLL
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",'SALARIES');
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT

            IF HREmployees.GET("Member No.") THEN BEGIN
             Gnjline."Shortcut Dimension 1 Code":= HREmployees."Global Dimension 1 Code";
             Gnjline."Shortcut Dimension 2 Code":=HREmployees."Global Dimension 2 Code";
            END;
            UNTIL Gnjline.NEXT=0;
        END;
        IF Gnjline."Shortcut Dimension 1 Code"='' THEN BEGIN
          IF UserSetup.GET(USERID) THEN BEGIN
            Gnjline."Shortcut Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
            Gnjline."Shortcut Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
            END;
            END;
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name",'AGENT');
        IF NOT Gnjline.FIND('-') THEN BEGIN
          GenJournalBatch.RESET;
          GenJournalBatch.SETRANGE("Journal Template Name","Journal Template Name");
          GenJournalBatch.SETRANGE(Name,"Journal Batch Name");
          IF GenJournalBatch.FIND('-') THEN BEGIN
          IF ApprovalsMgmt.HasApprovalEntries(GenJournalBatch.RECORDID)=FALSE THEN
          ERROR('Document must be sent for approved');
          //MESSAGE(FORMAT(ApprovalsMgmt.HasApprovalEntries(GenJournalBatch.RECORDID)));
          IF ApprovalsMgmt.HasOpenApprovalEntries(GenJournalBatch.RECORDID) THEN
          ERROR('Document must be approved');

          {IF ApprovalsMgmt.HasApprovedApprovalEntries(GenJournalBatch.RECORDID)=FALSE THEN
            ERROR('Document must be approved');}
          END;
        END;
        CheckUserBatchAttached();
        //Prevent Overdrawing Accounts
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT

               IF Gnjline."Debit Amount" > 0 THEN BEGIN
                  Account.RESET;
                  Account.SETRANGE(Account."No.",Gnjline."Account No.");
                  IF Account.FIND('-') THEN BEGIN
                      Account.CALCFIELDS(Account."Balance (LCY)");
                    //  IF Gnjline."Debit Amount" > (Account."Balance (LCY)") THEN
                       // ERROR('The following transaction will result in Over-withdrawal \Line No. '+FORMAT(Gnjline."Line No."));
                  END;
               END;
          UNTIL Gnjline.NEXT=0;
        END;

        //Prevent Overdrawing Accounts
        //FOR Loans
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT
             tempLoans.RESET;
             tempLoans.SETRANGE("Loan No.","Loan No");
            IF tempLoans.FINDFIRST THEN BEGIN
             Gnjline."Shortcut Dimension 1 Code":= tempLoans."Global Dimension 1 Code";
             Gnjline."Shortcut Dimension 2 Code":=tempLoans."Global Dimension 2 Code";
            END;
            UNTIL Gnjline.NEXT=0;
        END;

        #1..3
        */
        //end;


        //Unsupported feature: Code Modification on "PostAndPrint(Action 51).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post+Print",Rec);
        CurrentJnlBatchName := GETRANGEMAX("Journal Batch Name");
        CurrPage.UPDATE(FALSE);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //CheckUserBatchAttached();
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name",'AGENT');
        IF NOT Gnjline.FIND('-') THEN BEGIN
          GenJournalBatch.RESET;
          GenJournalBatch.SETRANGE("Journal Template Name","Journal Template Name");
          GenJournalBatch.SETRANGE(Name,"Journal Batch Name");
          IF GenJournalBatch.FIND('-') THEN BEGIN
          IF ApprovalsMgmt.HasApprovalEntries(GenJournalBatch.RECORDID)=FALSE THEN
          ERROR('Document must be sent for approved');
          //MESSAGE(FORMAT(ApprovalsMgmt.HasApprovalEntries(GenJournalBatch.RECORDID)));
          IF ApprovalsMgmt.HasOpenApprovalEntries(GenJournalBatch.RECORDID) THEN
          ERROR('Document must be approved');

          {IF ApprovalsMgmt.HasApprovedApprovalEntries(GenJournalBatch.RECORDID)=FALSE THEN
            ERROR('Document must be approved');}
          END;
        END;
        //FOR Loans
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT
             tempLoans.RESET;
             tempLoans.SETRANGE("Loan No.","Loan No");
            IF tempLoans.FINDFIRST THEN BEGIN
             Gnjline."Shortcut Dimension 1 Code":= tempLoans."Global Dimension 1 Code";
             Gnjline."Shortcut Dimension 2 Code":=tempLoans."Global Dimension 2 Code";
            END;
            UNTIL Gnjline.NEXT=0;
        END;

        #1..3
        */
        //end;


        //Unsupported feature: Code Modification on "SendApprovalRequestJournalBatch(Action 62).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ApprovalsMgmt.TrySendJournalBatchApprovalRequest(Rec);
        SetControlAppearance;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*

        TESTFIELD("Shortcut Dimension 1 Code");
        TESTFIELD("Shortcut Dimension 2 Code");
        {CheckUserBatchAttached();}
        //Prevent Overdrawing Accounts
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT

               IF Gnjline."Debit Amount" > 0 THEN BEGIN
                  Account.RESET;
                  Account.SETRANGE(Account."No.",Gnjline."Account No.");
                  IF Account.FIND('-') THEN BEGIN
                      Account.CALCFIELDS(Account."Balance (LCY)");
                      IF Gnjline."Debit Amount" > (Account."Balance (LCY)") THEN
                        ERROR('The following transaction will result in Over-withdrawal \Line No. '+FORMAT(Gnjline."Line No."));
                  END;
               END;
          UNTIL Gnjline.NEXT=0;
        END;

        //Prevent Overdrawing Accounts

        ApprovalsMgmt.TrySendJournalBatchApprovalRequest(Rec);
        SetControlAppearance;
        */
        //end;


        //Unsupported feature: Code Modification on "SendApprovalRequestJournalLine(Action 84).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetCurrentlySelectedLines(GenJournalLine);
        ApprovalsMgmt.TrySendJournalLineApprovalRequests(GenJournalLine);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name",'AGENT');
        IF NOT Gnjline.FIND('-') THEN BEGIN
        TESTFIELD("Shortcut Dimension 1 Code");
        TESTFIELD("Shortcut Dimension 2 Code");
        //CheckUserBatchAttached();
        //Prevent Overdrawing Accounts
        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT

               IF Gnjline."Debit Amount" > 0 THEN BEGIN
                  Account.RESET;
                  Account.SETRANGE(Account."No.",Gnjline."Account No.");
                  IF Account.FIND('-') THEN BEGIN
                      Account.CALCFIELDS(Account."Balance (LCY)");
                      IF Gnjline."Debit Amount" > (Account."Balance (LCY)") THEN
                        ERROR('The following transaction will result in Over-withdrawal \Line No. '+FORMAT(Gnjline."Line No."));
                  END;
               END;
          UNTIL Gnjline.NEXT=0;
        END;

        //Prevent Overdrawing Accounts


        GetCurrentlySelectedLines(GenJournalLine);
        ApprovalsMgmt.TrySendJournalLineApprovalRequests(GenJournalLine);
        END;

        Gnjline.RESET;
        Gnjline.SETRANGE(Gnjline."Journal Template Name","Journal Template Name");
        Gnjline.SETRANGE(Gnjline."Journal Batch Name",CurrentJnlBatchName);
        IF Gnjline.FIND('-') THEN BEGIN
           REPEAT

               IF Gnjline."Debit Amount" > 0 THEN BEGIN
                  Account.RESET;
                  Account.SETRANGE(Account."No.",Gnjline."Account No.");
                  IF Account.FIND('-') THEN BEGIN
                      Account.CALCFIELDS(Account."Balance (LCY)");
                      IF Gnjline."Debit Amount" > (Account."Balance (LCY)") THEN
                        ERROR('The following transaction will result in Over-withdrawal \Line No. '+FORMAT(Gnjline."Line No."));
                  END;
               END;
          UNTIL Gnjline.NEXT=0;
        END;
        */
        //end;
    }

    var
        Gnjline: Record "Gen. Journal Line";
        //Account: Record UnknownRecord39004285;
        GenJournalBatch: Record "Gen. Journal Batch";
        NotJournalUserErr: label 'User %1 is not attached to this batch, and hence can not modify the batch';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        UserSetup: Record "User Setup";
    // HREmployees: Record UnknownRecord39004043;
    //TODO tempLoans: Record UnknownRecord39004284;


    //Unsupported feature: Code Modification on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetUserInteractions;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetUserInteractions;
    CheckUserBatchAttached();
    */
    //end;


    //Unsupported feature: Code Modification on "SetControlAppearance(PROCEDURE 5)".

    //procedure SetControlAppearance();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF GenJournalBatch.GET("Journal Template Name","Journal Batch Name") THEN BEGIN
      ShowWorkflowStatusOnBatch := CurrPage.WorkflowStatusBatch.PAGE.SetFilterOnWorkflowRecord(GenJournalBatch.RECORDID);
      OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(GenJournalBatch.RECORDID);
      OpenApprovalEntriesOnJnlBatchExist := ApprovalsMgmt.HasOpenApprovalEntries(GenJournalBatch.RECORDID);
    END;
    OpenApprovalEntriesExistForCurrUser :=
      OpenApprovalEntriesExistForCurrUser OR
      ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);

    OpenApprovalEntriesOnJnlLineExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    OpenApprovalEntriesOnBatchOrCurrJnlLineExist := OpenApprovalEntriesOnJnlBatchExist OR OpenApprovalEntriesOnJnlLineExist;

    OpenApprovalEntriesOnBatchOrAnyJnlLineExist :=
      OpenApprovalEntriesOnJnlBatchExist OR
      ApprovalsMgmt.HasAnyOpenJournalLineApprovalEntries("Journal Template Name","Journal Batch Name");

    ShowWorkflowStatusOnLine := CurrPage.WorkflowStatusLine.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF GenJournalBatch.GET("Journal Template Name","Journal Batch Name") THEN;
    OpenApprovalEntriesExistForCurrUser :=
      ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(GenJournalBatch.RECORDID) OR
      ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);

    OpenApprovalEntriesOnJnlBatchExist := ApprovalsMgmt.HasOpenApprovalEntries(GenJournalBatch.RECORDID);
    #10..17
    ShowWorkflowStatusOnBatch := CurrPage.WorkflowStatusBatch.PAGE.SetFilterOnWorkflowRecord(RECORDID);
    */
    //end;

    local procedure CheckUserBatchAttached()
    begin
        GenJournalBatch.Get(Rec."Journal Template Name", Rec."Journal Batch Name");
        if GenJournalBatch."User Id" <> UserId then Error(NotJournalUserErr, UserId);
    end;
}
