#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532265 "Loan Disbursement Header"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    RefreshOnActivate = true;
    SourceTable = "Loan Disbursement Header";

    layout
    {
        area(content)
        {
            group(Control1)
            {
                Editable = ApprovedEdit;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Subsequent Disbursements"; Rec."Subsequent Disbursements")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if Rec."Subsequent Disbursements" = Rec."subsequent disbursements"::Yes then begin
                            SubseqDisb := true;
                            SubseqDisbs := false;
                        end else begin
                            SubseqDisb := false;
                            SubseqDisbs := true;
                        end;
                    end;
                }
                field("Disbursement Destination"; Rec."Disbursement Destination")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Disburse Accounts"; Rec."Disburse Accounts")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                    ApplicationArea = All;
                }
                field("Special Processing Commission"; Rec."Special Processing Commission")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Date Posted"; Rec."Date Posted")
                {
                    ApplicationArea = All;
                }
                field("Time Posted"; Rec."Time Posted")
                {
                    ApplicationArea = All;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                group("Partial Disbursements")
                {
                    Editable = ApprovedEdit;
                    Visible = SubseqDisb;
                    field("Loan Product Type"; Rec."Loan Product Type")
                    {
                        ApplicationArea = All;
                        Editable = SubseqDisb;
                        Visible = SubseqDisb;
                    }
                    field("Issued Date From"; Rec."Issued Date From")
                    {
                        ApplicationArea = All;
                    }
                    field("Issued Date To"; Rec."Issued Date To")
                    {
                        ApplicationArea = All;
                        Editable = SubseqDisb;
                        Visible = SubseqDisb;
                    }
                }
            }
            part(PVLines; "Loan Disbursement Lines")
            {
                Editable = ApprovedEdit;
                SubPageLink = No = field("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Post)
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    // Lainisha Take into account scenario where staff member changes batch no on an application card after already suggesting disbursement on another batch no
                    DisbLines.Reset;
                    DisbLines.SetRange(DisbLines.No, Rec."No.");
                    if DisbLines.FindFirst then begin
                        repeat

                            LoanApp.Get(DisbLines."Loan No.");

                            if LoanApp."Batch No." <> DisbLines.No then begin

                                Error('The batch no from Loan Application Card No ' + Format(DisbLines."Loan No.") + ' has been changed. Please suggest the disbursement lines again to continue.');

                            end;

                        until DisbLines.Next = 0;
                    end;
                    //END Batch No Change Scenario

                    Rec.TestField(Rec.Posted, false);
                    Rec.TestField(Rec.Status, Rec.Status::Approved);
                    if Rec."Disbursement Destination" <> Rec."disbursement destination"::Normal then
                        Rec.TestField(Rec."Disburse Accounts");
                    if Rec."Subsequent Disbursements" = Rec."subsequent disbursements"::No then
                        Posting.PostLoan(Rec."No.")
                    else
                        Posting."PostLoan Subsequent Disbursements"(Rec."No.");
                end;
            }
            separator(Action12)
            {
            }
            action("Suggest Disbursements")
            {
                ApplicationArea = All;
                Image = SuggestCustomerBill;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SubseqDisbs;

                trigger OnAction()
                begin
                    //Validations
                    Rec.TestField(Rec.Posted, false);
                    Rec.TestField(Rec.Status, Rec.Status::Open);
                    // GetIfNothingSelected;
                    // DisbLines.RESET;
                    // DisbLines.SETRANGE(DisbLines.No,Rec."No.");
                    // IF DisbLines.FIND('-') THEN
                    //  BEGIN
                    //    REPEAT
                    //      DisbLines.DELETE;
                    //      UNTIL DisbLines.NEXT=0;
                    //      END;
                    DisbLines.Reset;
                    DisbLines.SetRange(DisbLines.No, Rec."No.");
                    if DisbLines.Find('-') then begin
                        if Confirm('The lines will be deleted and recreated. Are you sure you want to proceed?', false) = true then
                            DisbLines.DeleteAll
                        else begin
                            Message('Proceed and process. The lines will not be regenerated');
                            exit;
                        end;
                    end;
                    Loans.Reset;
                    //Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SetRange(Loans.Posted, false);
                    Loans.SetRange(Loans."Batch No.", Rec."No.");
                    if Loans.Find('-') then begin
                        repeat
                            if Loans.Status <> Loans.Status::Approved then
                                Error(LoanNotApproved, Loans."Loan No.");
                            EntryNo := EntryNo + 1000;
                            DisbLines.Init;
                            DisbLines."Line No." := EntryNo;
                            DisbLines."Loan No." := Loans."Loan No.";
                            DisbLines.Validate(DisbLines."Loan No.");
                            DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                            DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                            DisbLines.No := Rec."No.";
                            DisbLines.Insert;
                        //Tag that it has been suggested
                        //Loans."Already Suggested":=TRUE;
                        //Loans.MODIFY;
                        until Loans.Next = 0;
                    end else
                        Error("MissingLoans:");




                    /*
                    IF "Subsequent Disbursements"="Subsequent Disbursements"::Yes THEN
                      ERROR(Text003);
                    
                    GetIfNothingSelected;
                    
                    IF ("Issued Date From"<>0D ) AND ("Issued Date To"=0D) THEN
                      ERROR("LoanDateErr:");
                    
                    IF ("Issued Date From"=0D ) AND ("Issued Date To"<>0D) THEN
                      ERROR("LoanDateErr:");
                    
                    IF "Issued Date From">"Issued Date To" THEN
                      ERROR("LoanDateErr:");
                    
                    
                    //Date only placed--1
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    //"Loan Product Type" only placed--2
                    
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim one only--3
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim 2 only--4
                    
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dates and Loan type placed--5
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //"Loan Product Type" and Dim1 placed--6
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //"Loan Product Type" AND dim2--7
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim 1 and dates-8
                    
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim1 and dim 2--9
                    
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim 2 and datess--10
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //All present--11
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Ltype Dim1 and dim2--12
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    //Ltype Dim1 and dates--13
                    
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"<>'') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    //Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Ltype Dim2 and dates--14
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                    //Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    
                    //Dim1 Dim2 and dates--15
                    IF ("Loan Product Type"<>'') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"<>'') AND ("Issued Date From"<>0D) AND ("Issued Date To"<>0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                    
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                    IF ("Loan Product Type"='') AND ("Global Dimension 1 Code"='') AND ("Global Dimension 2 Code"='') AND ("Issued Date From"=0D) AND ("Issued Date To"=0D) THEN BEGIN
                    EntryNo:=0;
                    Loans.RESET;
                    //Loans.SETRANGE(Loans."Loan Product Type","Loan product Type");
                    //Loans.SETRANGE(Loans."Global Dimension 1 Code","Global Dimension 1 Code");
                    //Loans.SETRANGE(Loans."Global Dimension 2 Code","Global Dimension 2 Code");
                    //Loans.SETRANGE(Loans."Disbursement Date","Issued Date From","Issued Date To");
                    Loans.SETRANGE(Loans.Status,Loans.Status::Approved);
                    Loans.SETRANGE(Loans.Posted,FALSE);
                    Loans.SETRANGE(Loans."Already Suggested",FALSE);
                    IF Loans.FIND('-') THEN BEGIN
                      REPEAT
                        EntryNo:=EntryNo+1000;
                        DisbLines.INIT;
                        DisbLines."Line No.":= EntryNo;
                        DisbLines."Loan No.":=Loans."Loan No.";
                        DisbLines.VALIDATE(DisbLines."Loan No.");
                        DisbLines."Global Dimension 1 Code":=Loans."Global Dimension 1 Code";
                        DisbLines."Global Dimension 2 Code":=Loans."Global Dimension 2 Code";
                        DisbLines.No:="No.";
                        DisbLines.INSERT;
                        //Tag that it has been suggested
                        Loans."Already Suggested":=TRUE;
                        Loans.MODIFY;
                      UNTIL Loans.NEXT=0;
                    END ELSE
                    ERROR("MissingLoans:");
                    END;
                    
                     */

                end;
            }
            separator(Action13)
            {
            }
            action("Suggest Partial Disbursements Due")
            {
                ApplicationArea = All;
                Image = SelectEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = SubseqDisb;

                trigger OnAction()
                begin
                    //ERROR('Invalid action....');
                    Rec.TestField(Rec.Posted, false);
                    Rec.TestField(Rec.Status, Rec.Status::Open);
                    if Rec."Subsequent Disbursements" = Rec."subsequent disbursements"::No then
                        Error(Text003);
                    GetIfNothingSelected;
                    DisbLines.Reset;
                    DisbLines.SetRange(DisbLines.No, Rec."No.");
                    if DisbLines.Find('-') then begin
                        //REPEAT
                        if not Confirm('The lines will be deleted and recreated. Are you sure you want to proceed?', false) = true then
                            exit else
                            DisbLines.DeleteAll
                        // DisbLines.DELETE;
                        // UNTIL DisbLines.NEXT=0;
                    end;

                    if (Rec."Issued Date From" = 0D) or (Rec."Issued Date To" = 0D) then
                        Error(Text005);

                    if Rec."Issued Date To" < Rec."Issued Date From" then
                        Error("LoanDateErr:");


                    //Date only placed--1
                    if (Rec."Loan Product Type" = '') and (Rec."Global Dimension 1 Code" = '') and (Rec."Global Dimension 2 Code" = '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Approved Amount" := Loans."Approved Amount";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.No := Rec."No.";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;


                                    until PartDisb.Next = 0;
                                end;


                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;

                    //Dim1 and dates

                    if (Rec."Loan Product Type" <> '') and (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" = '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        //Loans.SETRANGE(Loans."Loan Product Type","Loan Product Type");
                        Loans.SetRange(Loans."Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);

                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines.No := Rec."No.";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;


                    //Loan Type and dates
                    if (Rec."Loan Product Type" <> '') and (Rec."Global Dimension 1 Code" = '') and (Rec."Global Dimension 2 Code" = '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Loan Product Type", Rec."Loan Product Type");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.No := Rec."No.";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;


                    //Dim 1 dim 2 and dates only--5

                    if (Rec."Loan Product Type" = '') and (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" <> '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Global Dimension 2 Code", Rec."Global Dimension 2 Code");
                        Loans.SetRange(Loans."Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines.No := Rec."No.";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;


                    //Dim 1 ,Dates and Loan type placed--6
                    if (Rec."Loan Product Type" <> '') and (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" = '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Loan Product Type", Rec."Loan Product Type");
                        Loans.SetRange(Loans."Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.No := Rec."No.";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;


                    //Dim 2 ,Dates and Loan type placed--7
                    if (Rec."Loan Product Type" <> '') and (Rec."Global Dimension 1 Code" = '') and (Rec."Global Dimension 2 Code" <> '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Loan Product Type", Rec."Loan Product Type");
                        Loans.SetRange(Loans."Global Dimension 2 Code", Rec."Global Dimension 2 Code");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.No := Rec."No.";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;



                    //Dim 2 ,Dates and Loan type placed--7
                    if (Rec."Loan Product Type" <> '') and (Rec."Global Dimension 1 Code" <> '') and (Rec."Global Dimension 2 Code" <> '') and (Rec."Issued Date From" <> 0D) and (Rec."Issued Date To" <> 0D) then begin
                        EntryNo := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans."Loan Product Type", Rec."Loan Product Type");
                        Loans.SetRange(Loans."Global Dimension 2 Code", Rec."Global Dimension 2 Code");
                        Loans.SetRange(Loans."Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans.Posted, true);
                        Loans.SetRange(Loans."Mode of Disbursement", Loans."mode of disbursement"::"Partial Disbursement");
                        if Loans.Find('-') then begin
                            repeat
                                PartDisb.Reset;
                                PartDisb.SetRange(PartDisb."Loan No.", Loans."Loan No.");
                                PartDisb.SetRange(PartDisb.Posted, false);
                                PartDisb.SetRange(PartDisb."Scheduled Disbursement Date", 0D, Rec."Issued Date To");
                                if PartDisb.Find('-') then begin
                                    repeat
                                        EntryNo := EntryNo + 1000;
                                        DisbLines.Init;
                                        DisbLines."Line No." := EntryNo;
                                        DisbLines."Loan No." := PartDisb."Loan No.";
                                        DisbLines."Disbursement Amount" := PartDisb.Amount;
                                        DisbLines.Date := Today;
                                        DisbLines."Account No." := Loans."Loan Account";
                                        DisbLines."Account Name" := Loans."Member Name";
                                        DisbLines."Global Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                        DisbLines."Global Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                        DisbLines.No := Rec."No.";
                                        DisbLines."Disbursement Serial - PD" := PartDisb."Entry No";
                                        DisbLines.Insert;
                                        //Tag that it has been suggested
                                        PartDisb."Suggested for Disbursement" := true;
                                        PartDisb.Modify;
                                    until PartDisb.Next = 0;
                                end;
                            until Loans.Next = 0;
                        end else
                            Error("MissingLoans:");
                    end;
                end;
            }
            separator(Action21)
            {
            }
            action(SendApprovalRequest)
            {
                ApplicationArea = All;
                Caption = 'Send A&pproval Request';
                Enabled = not OpenApprovalEntriesExist;
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    VarVariant := Rec;
                    if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                        CustomApprovals.OnSendDocForApproval(VarVariant);
                end;
            }
            action(CancelApprovalRequest)
            {
                ApplicationArea = All;
                Caption = 'Cancel Approval Re&quest';
                Enabled = OpenApprovalEntriesExist;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    VarVariant := Rec;
                    CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                end;
            }
            action(Approvals)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Image = Approvals;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                    approvalsMgmt: Codeunit "Approvals Mgmt.";
                begin

                    approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                end;
            }
            separator(Action5)
            {
            }
            action("Loan Disbursement Schedule")
            {
                ApplicationArea = All;
                Image = ReceiveLoaner;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Batches.Reset;
                    Batches.SetRange(Batches."No.", Rec."No.");
                    if Batches.Find('-') then begin
                        Report.Run(39004270, true, false, Batches);
                    end;
                end;
            }
            action(REOPEN)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        StatusControl;
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."Subsequent Disbursements" = Rec."subsequent disbursements"::Yes then begin
            SubseqDisb := true;
            SubseqDisbs := false;
        end else begin
            SubseqDisb := false;
            SubseqDisbs := true;
        end;
    end;

    trigger OnOpenPage()
    begin
        if Rec."Subsequent Disbursements" = Rec."subsequent disbursements"::Yes then begin
            SubseqDisb := true;
            SubseqDisbs := false;
        end else begin
            SubseqDisb := false;
            SubseqDisbs := true;
        end;
        StatusControl;
    end;

    var
        Text001: label 'This Document no %1 has printed Cheque No %2 which will have to be voided first before reposting.';
        Text000: label 'Do you want to Void Check No %1';
        Text002: label 'You have selected post and generate a computer cheque ensure that your cheque printer is ready do you want to continue?';
        Posting: Codeunit "Loans Process";
        Batches: Record "Loan Disbursement Header";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        GetScore: Codeunit "DCS Integrator Func Base";
        "LoanDateErr:": label 'Dates are inconsistent';
        EntryNo: Integer;
        Loans: Record Loans;
        DisbLines: Record "Loan Disbursement Lines";
        "MissingLoans:": label 'There are missing loans within the filter';
        PartDisb: Record "Partial Disbursement Schedule";
        Text003: label 'This option is meant for subsequent disbursements - Partial';
        Text004: label 'This option is first time disbursements';
        Text005: label 'Dates cannot be blank';
        LoanApp: Record Loans;
        LoanNotApproved: label 'Loan No. %1 in the current batch is not approved. Remove from batch or approve first';
        SubseqDisb: Boolean;
        ApprovedEdit: Boolean;
        SubseqDisbs: Boolean;

    local procedure GetIfNothingSelected()
    begin
    end;


    procedure StatusControl()
    begin
        ApprovedEdit := true;
        case Rec.Status of
            Rec.Status::Pending, Rec.Status::Approved, Rec.Status::Rejected:
                begin
                    ApprovedEdit := false;
                end;
            Rec.Status::Open:
                begin
                    ApprovedEdit := true;
                end;
        end;
    end;
}

