#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532356 "Membership Closure"
{
    PageType = Card;
    SourceTable = "Membership closure";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Closing Date"; Rec."Closing Date")
                {
                    ApplicationArea = All;
                }
                field("Closure Type"; Rec."Closure Type")
                {
                    ApplicationArea = All;
                }
                field("Close Account"; Rec."Close Account")
                {
                    ApplicationArea = All;
                }
                field("Loans Option"; Rec."Loans Option")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Loan"; Rec."Total Loan")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Interest"; Rec."Total Interest")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Member Savings"; Rec."Member Savings")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Deposit Refundable"; Rec."Deposit Refundable")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Enabled = false;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("Benevolent Fund"; Rec."Benevolent Fund")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control18; "Account Closure Line")
            {
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Resignation Slip")
            {
                ApplicationArea = All;
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Membershipclosure.Reset;
                    Membershipclosure.SetRange(Membershipclosure."Member No.", Rec."Member No.");
                    if Membershipclosure.Find('-') then begin
                        Report.Run(39004373, true, false, Membershipclosure);
                    end;
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    MCAcc: Record Vendor;
                begin

                    if Rec.Posted = true then
                        Error(ErrTxt0000);


                    if Rec."Deposit Refundable" <= 0 then
                        Error(ErrTxt0001);

                    Rec.TestField(Rec."Closing Date");

                    if Rec.Status <> Rec.Status::Approved then
                        Error(ErrTxt0002);


                    if Members.Get(Rec."Member No.") then begin
                        if Confirm(ConfmTxt0003) = false then
                            exit;

                        GeneralSetUp.Get();
                        BankingUserTemplate.Get(UserId);
                        if UserSetup.Get(UserId) then begin
                            Dim1 := UserSetup."Global Dimension 1 Code";
                            Dim2 := UserSetup."Global Dimension 2 Code";
                        end;

                        Jtemplate := BankingUserTemplate."Check Off Template";
                        JBatch := BankingUserTemplate."Check Off Batch";


                        //delete journal line
                        Gnljnline.Reset;
                        Gnljnline.SetRange("Journal Template Name", Jtemplate);
                        Gnljnline.SetRange("Journal Batch Name", JBatch);
                        Gnljnline.DeleteAll;
                        //end of deletion

                        Totalrecovered := 0;
                        TotalSaving := 0;
                        AvailableShares := Rec."Member Savings";
                        Funeral := 0;

                        //Members."Withdrawal Posted":=TRUE;
                        //Advice:=TRUE;
                        //Members.MODIFY;


                        //Close Accounts
                        ClosureAccounts.Reset;
                        ClosureAccounts.SetRange(ClosureAccounts."No.", Rec."No.");
                        ClosureAccounts.SetRange(ClosureAccounts.Close, true);
                        if ClosureAccounts.Find('-') then begin
                            repeat
                                if ProdutFactory.Get(ClosureAccounts."Product Type") then begin
                                    //IF ProdutFactory."Account Type"<>ProdutFactory."Account Type"::"Share Deposit Account" THEN BEGIN

                                    LineNo := LineNo + 10000;
                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                    Txt0004, ClosureAccounts.Balance, ClosureAccounts."Account No.", Rec."Closing Date", BalAccType,
                                    BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                    //LoanAmount:=LoanAmount-ABS(Amt);

                                    //CLosure Fee
                                    //*Oketch AccountClosureFee:=ProdutFactory."Closure Fee";
                                    AccountClosureFee := 0;
                                    TransactionCharges.Reset;
                                    TransactionCharges.SetRange(TransactionCharges."Transaction Type", ProdutFactory."Closure Fee");
                                    if TransactionCharges.Find('-') then begin
                                        repeat
                                            Amount[1] := 0;
                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                                                Amount[1] := (Rec."Member Savings" * TransactionCharges."Percentage of Amount") * 0.01
                                            else
                                                Amount[1] := TransactionCharges."Charge Amount";

                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                                TariffDetails.Reset;
                                                TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                                if TariffDetails.Find('-') then begin
                                                    repeat
                                                        if (Rec."Member Savings" >= TariffDetails."Lower Limit") and
                                                            (Rec."Member Savings" <= TariffDetails."Upper Limit") then begin
                                                            if TariffDetails."Use Percentage" then
                                                                Amount[1] := Rec."Member Savings" * TariffDetails.Percentage * 0.01
                                                            else
                                                                Amount[1] := TariffDetails."Charge Amount";
                                                        end;
                                                    until TariffDetails.Next = 0;
                                                end;
                                            end;
                                            Amount[2] += Amount[1];
                                        until TransactionCharges.Next = 0;
                                    end;
                                    AccountClosureFee := Amount[2];
                                    //*

                                    LineNo := LineNo + 10000;
                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                    Txt0010, AccountClosureFee, ClosureAccounts."Account No.", Rec."Closing Date", BalAccType,
                                    GeneralSetUp."Withdrawal Fee Account", '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);


                                    TotalSaving := TotalSaving + (ClosureAccounts.Balance);//-AccountClosureFee)
                                                                                           //END;
                                end;

                                if Rec."Closure Type" = Rec."closure type"::"Withdrawal - Normal" then begin
                                    if SavingsAccounts.Get(ClosureAccounts."Account No.") then begin
                                        SavingsAccounts.Status := SavingsAccounts.Status::Closed;
                                        SavingsAccounts.Modify;
                                    end;
                                end else begin
                                    if SavingsAccounts.Get(ClosureAccounts."Account No.") then begin
                                        if SavingsAccounts."Product Category" <> SavingsAccounts."product category"::"Junior Savings" then
                                            SavingsAccounts.Status := SavingsAccounts.Status::Deceased
                                        else
                                            SavingsAccounts.Status := SavingsAccounts.Status::Closed;
                                        SavingsAccounts.Modify;
                                    end;
                                end;
                            until ClosureAccounts.Next = 0;

                            if Rec."Closure Type" = Rec."closure type"::"Withdrawal - Death" then begin
                                if GeneralSetUp."Funeral Amount" > 0 then
                                    Funeral := GeneralSetUp."Funeral Amount";

                            end;

                        end;
                        //End of Close Accounts


                        if Rec."Closure Type" = Rec."closure type"::"Withdrawal - Normal" then begin
                            Loans.Reset;
                            Loans.SetRange(Loans."Member No.", Rec."Member No.");
                            if Loans.Find('-') then begin
                                repeat
                                    RecoverLoan := true;
                                    if (Rec."Loans Option" = Rec."loans option"::"Long Term") and (Loans."Loan Span" = Loans."loan span"::"Short Term") then
                                        RecoverLoan := false;

                                    if (Rec."Loans Option" = Rec."loans option"::"Short Term") and (Loans."Loan Span" = Loans."loan span"::"Long Term") then
                                        RecoverLoan := false;

                                    if (Rec."Loans Option" = Rec."loans option"::" ") then
                                        RecoverLoan := false;
                                    if RecoverLoan = true then begin

                                        Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

                                        //Recover Interest
                                        if Loans."Outstanding Interest" > 0 then begin
                                            //**Interest:=0;



                                            Interest := Loans."Outstanding Interest";
                                            LRepayment := Loans."Outstanding Balance";
                                            if (AvailableShares > 0) and (Interest > 0) then begin

                                                //Interest Recovery
                                                LineNo := LineNo + 10000;
                                                AcctType := Accttype::Credit;
                                                TransType := Transtype::"Interest Paid";
                                                if AvailableShares < Interest then
                                                    Amt := -1 * AvailableShares
                                                else
                                                    Amt := -1 * Interest;

                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                                Txt0005, Amt, Loans."Loan Account", Rec."Closing Date", BalAccType,
                                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                                //LoanAmount:=LoanAmount-ABS(Amt);


                                                AvailableShares := AvailableShares - (Amt * -1);
                                                Totalrecovered := Totalrecovered + (Amt * -1);
                                                TotalSaving := TotalSaving + (Amt);
                                                Amt := 0;

                                            end;
                                        end;
                                        //Recover Repayment
                                        //**LRepayment:=0;
                                        if Loans."Outstanding Balance" > 0 then
                                            LRepayment := Loans."Outstanding Balance"
                                        else
                                            LRepayment := 0;

                                        if (AvailableShares > 0) and (LRepayment > 0) then begin
                                            LineNo := LineNo + 10000;
                                            AcctType := Accttype::Credit;
                                            TransType := Transtype::Repayment;
                                            if AvailableShares < LRepayment then
                                                Amt := -1 * AvailableShares
                                            else
                                                Amt := -1 * LRepayment;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                            Txt0006, Amt, Loans."Loan Account", Rec."Closing Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                            AvailableShares := AvailableShares - (Amt * -1);
                                            Totalrecovered := Totalrecovered + (Amt * -1);
                                            TotalSaving := TotalSaving + (Amt);
                                            Amt := 0;

                                        end;
                                        //Loans."Recovered Balance":=Loans."Outstanding Balance";
                                        //Loans.MODIFY;
                                    end;
                                until Loans.Next = 0;
                            end;

                            //Withdrawal Fee
                            if GeneralSetUp."Withdrawal Fee" > 0 then begin
                                LineNo := LineNo + 10000;
                                AcctType := Accttype::"G/L Account";
                                TransType := Transtype::" ";
                                GeneralSetUp.TestField(GeneralSetUp."Withdrawal Fee Account");

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                Txt0009 + ClosureAccounts."No.", -GeneralSetUp."Withdrawal Fee", GeneralSetUp."Withdrawal Fee Account", Rec."Closing Date", BalAccType,
                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                TotalSaving := TotalSaving - (GeneralSetUp."Withdrawal Fee");

                            end;

                            //Recover Through Saving the Balance
                            //TotalSaving:=0;//TotalSaving-TCharges;
                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange(SavingsAccounts."Loan Disbursement Account", true);
                            SavingsAccounts.SetRange(SavingsAccounts."Member No.", Rec."Member No.");
                            if SavingsAccounts.Find('-') then begin
                                LineNo := LineNo + 10000;
                                AcctType := Accttype::Savings;
                                TransType := Transtype::" ";

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                Txt0007 + ClosureAccounts."No.", -(TotalSaving), SavingsAccounts."No.", Rec."Closing Date", BalAccType,
                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                            end;

                            //*********************Premature Withdrawal
                            MemberwithdrawalNotice.Reset;
                            MemberwithdrawalNotice.SetRange(MemberwithdrawalNotice."Member No.", Rec."Member No.");
                            MemberwithdrawalNotice.SetRange(MemberwithdrawalNotice.Status, MemberwithdrawalNotice.Status::Approved);
                            if MemberwithdrawalNotice.Find('+') then begin
                                if MemberwithdrawalNotice."Maturity Date" > Rec."Closing Date" then begin

                                    TransactionTypes.Reset;
                                    TransactionTypes.SetRange(TransactionTypes.Type, TransactionTypes.Type::"Member Withdrawal");
                                    if TransactionTypes.Find('-') then begin
                                    end;

                                    //Charges
                                    TCharges := 0;

                                    TransactionCharges.Reset;
                                    TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransactionTypes.Code);
                                    if TransactionCharges.Find('-') then begin
                                        repeat
                                            LineNo := LineNo + 10000;

                                            ChargeAmount := 0;
                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                                ChargeAmount := (TotalSaving * TransactionCharges."Percentage of Amount") * 0.01
                                            else
                                                ChargeAmount := TransactionCharges."Charge Amount";

                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                                TariffDetails.Reset;
                                                TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                                if TariffDetails.Find('-') then begin
                                                    repeat
                                                        if (TotalSaving >= TariffDetails."Lower Limit") and (TotalSaving <= TariffDetails."Upper Limit") then begin
                                                            if TariffDetails."Use Percentage" = true then begin
                                                                ChargeAmount := TotalSaving * TariffDetails.Percentage * 0.01;
                                                            end else begin
                                                                ChargeAmount := TariffDetails."Charge Amount"
                                                            end;
                                                        end;
                                                    until TariffDetails.Next = 0;
                                                end;
                                            end;

                                            LineNo := LineNo + 10000;
                                            AcctType := Accttype::Savings;
                                            TransType := Transtype::" ";

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                            TransactionCharges.Description + ClosureAccounts."No.", ChargeAmount, SavingsAccounts."No.", Rec."Closing Date", BalAccType,
                                            TransactionCharges."G/L Account", '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);


                                            //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                            if TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty" then begin
                                                //Excise Duty

                                                LineNo := LineNo + 10000;
                                                AcctType := Accttype::Savings;
                                                TransType := Transtype::" ";

                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                                Txt0001 + ClosureAccounts."No.", (ChargeAmount * GeneralSetUp."Excise Duty (%)") * 0.01, SavingsAccounts."No.", Rec."Closing Date", BalAccType,
                                                GeneralSetUp."Excise Duty G/L", '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                                //TCharges:=TCharges+ChargeAmount;
                                            end;
                                        until TransactionCharges.Next = 0;
                                    end;

                                end;
                            end else begin
                                //Charges

                                TransactionTypes.Reset;
                                TransactionTypes.SetRange(TransactionTypes.Type, TransactionTypes.Type::"Member Withdrawal");
                                if TransactionTypes.Find('-') then begin
                                    // MESSAGE('%1 and %2 and %3',TransactionTypes.Code,Transaction,TransactionTypes.Type);

                                end;
                                TCharges := 0;
                                TransactionCharges.Reset;
                                TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransactionTypes.Code);
                                if TransactionCharges.Find('-') then begin
                                    repeat
                                        LineNo := LineNo + 10000;

                                        ChargeAmount := 0;
                                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                            ChargeAmount := (TotalSaving * TransactionCharges."Percentage of Amount") * 0.01
                                        else
                                            ChargeAmount := TransactionCharges."Charge Amount";

                                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                            TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                            TariffDetails.Reset;
                                            TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                            if TariffDetails.Find('-') then begin
                                                repeat
                                                    if (TotalSaving >= TariffDetails."Lower Limit") and (TotalSaving <= TariffDetails."Upper Limit") then begin
                                                        if TariffDetails."Use Percentage" = true then begin
                                                            ChargeAmount := TotalSaving * TariffDetails.Percentage * 0.01;
                                                        end else begin
                                                            ChargeAmount := TariffDetails."Charge Amount"
                                                        end;
                                                    end;
                                                until TariffDetails.Next = 0;
                                            end;
                                        end;

                                        LineNo := LineNo + 10000;
                                        AcctType := Accttype::Savings;
                                        TransType := Transtype::" ";

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                        TransactionCharges.Description + ClosureAccounts."No.", ChargeAmount, SavingsAccounts."No.", Rec."Closing Date", BalAccType,
                                        TransactionCharges."G/L Account", '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);


                                        //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                        if TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty" then begin
                                            //Excise Duty

                                            LineNo := LineNo + 10000;
                                            AcctType := Accttype::Savings;
                                            TransType := Transtype::" ";

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                            Txt0001 + ClosureAccounts."No.", (ChargeAmount * GeneralSetUp."Excise Duty (%)") * 0.01, SavingsAccounts."No.", Rec."Closing Date", BalAccType,
                                            GeneralSetUp."Excise Duty G/L", '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                            TCharges := TCharges + ChargeAmount;
                                        end;
                                    until TransactionCharges.Next = 0;
                                end;

                            end;
                            //^^
                        end else begin

                            //Death Withdrawal loan Recovery
                            Loans.Reset;
                            Loans.SetRange(Loans."Member No.", Rec."Member No.");
                            if Loans.Find('-') then begin
                                repeat
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

                                    //Recover Interest
                                    if Loans."Outstanding Interest" > 0 then begin
                                        //**Interest:=0;
                                        Interest := Loans."Outstanding Interest";
                                        LRepayment := Loans."Outstanding Balance";
                                        if Interest > 0 then begin
                                            //Interest Recovery
                                            LineNo := LineNo + 10000;
                                            AcctType := Accttype::Credit;
                                            TransType := Transtype::"Interest Due";

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                            Txt0005, Interest * -1, Loans."Loan Account", Rec."Closing Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                            Totalrecovered := Totalrecovered + (Interest);

                                        end;
                                    end;
                                    //Recover Repayment
                                    //**LRepayment:=0;
                                    LRepayment := Loans."Outstanding Balance";

                                    //IF (AvailableShares > 0) AND (LRepayment > 0) THEN BEGIN
                                    if LRepayment > 0 then begin
                                        LineNo := LineNo + 10000;
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::Repayment;

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                        Txt0006, LRepayment * -1, Loans."Loan Account", Rec."Closing Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        Totalrecovered := Totalrecovered + (LRepayment);

                                    end;
                                until Loans.Next = 0;
                            end;

                            //Funeral Fee
                            if GeneralSetUp."Funeral Amount" > 0 then begin

                                LineNo := LineNo + 10000;
                                AcctType := Accttype::"G/L Account";
                                TransType := Transtype::" ";

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                Txt0008 + ClosureAccounts."No.", GeneralSetUp."Funeral Amount", GeneralSetUp."Unloged Claims Account", Rec."Closing Date", BalAccType,
                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                TotalSaving := TotalSaving - (GeneralSetUp."Funeral Amount");
                            end;

                            //Unlogge Claims

                            LineNo := LineNo + 10000;
                            AcctType := Accttype::"G/L Account";
                            TransType := Transtype::" ";
                            GeneralSetUp.TestField("Unloged Claims Account");
                            GeneralSetUp.TestField("Insurance Name");

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                            GeneralSetUp."Insurance Name" + Rec."No.", Totalrecovered, GeneralSetUp."Unloged Claims Account", Rec."Closing Date", BalAccType,
                            BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                            //Withdrawal Fee
                            if GeneralSetUp."Withdrawal Fee" > 0 then begin
                                LineNo := LineNo + 10000;
                                AcctType := Accttype::"G/L Account";
                                TransType := Transtype::" ";
                                GeneralSetUp.TestField(GeneralSetUp."Withdrawal Fee Account");

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                                Txt0009 + ClosureAccounts."No.", -GeneralSetUp."Withdrawal Fee", GeneralSetUp."Withdrawal Fee Account", Rec."Closing Date", BalAccType,
                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                TotalSaving := TotalSaving - (GeneralSetUp."Withdrawal Fee");

                            end;


                            //Recover Through Saving the Balance
                            MCAcc.Reset;
                            MCAcc.SetRange("No.", 'MC-' + SavingsAccounts."Member No.");
                            if not MCAcc.Find('-') then begin
                                MCAcc."No." := 'MC-' + SavingsAccounts."Member No.";
                                MCAcc.Name := SavingsAccounts.Name;
                                MCAcc."Post Code" := SavingsAccounts."Post Code";
                                MCAcc.Address := SavingsAccounts."Post Code";
                                MCAcc."Vendor Posting Group" := 'EXMEMBER';
                                MCAcc.Insert(true);
                            end;


                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange(SavingsAccounts."Loan Disbursement Account", true);
                            SavingsAccounts.SetRange(SavingsAccounts."Member No.", Rec."Member No.");
                            if SavingsAccounts.Find('-') then begin
                                SavingsAccounts.Status := SavingsAccounts.Status::Deceased;
                            end;

                            LineNo := LineNo + 10000;
                            AcctType := Accttype::Vendor;
                            TransType := Transtype::" ";

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, Rec."No.",
                            Txt0007 + ClosureAccounts."No.", -(TotalSaving - ChargeAmount), 'MC-' + SavingsAccounts."Member No.", Rec."Closing Date", BalAccType,
                            BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);


                        end;

                        //Post New
                        JournalPosting.CompletePosting(Jtemplate, JBatch);
                        //Post New

                        if Members.Status = Members.Status::"Withdrawal Application" then begin
                            Members.Blocked := Members.Blocked::All;
                        end;
                        Rec.Posted := true;

                        Members.Status := Members.Status::Closed;
                        Members.Blocked := Members.Blocked::All;
                        Members.Modify;
                        Rec.Modify;

                        Message('Closure posted successfully.');

                    end;
                end;
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = Job;
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        if (Rec."Total Interest" + Rec."Total Loan") > Rec."Member Savings" then
                            Error(Txt0002);
                        Rec.TestField(Rec.Remarks);

                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);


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
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        if Rec.Status <> Rec.Status::Pending then
                            Error(DocMustbePending);

                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Posted = true then
            CurrPage.Editable := false;
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        if (Rec.Status = Rec.Status::Approved) or (Rec.Status = Rec.Status::Pending) then
            CurrPage.Editable := false;
    end;

    var
        ErrTxt0000: label 'Account already Posted';
        ErrTxt0001: label 'Account cannot be colsed, insufficient funds';
        ErrTxt0002: label 'The request must be approved';
        Members: Record Members;
        ConfmTxt0003: label 'Are you sure you want to recover the loans from the members shares?';
        GeneralSetUp: Record "General Set-Up";
        BankingUserTemplate: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        Totalrecovered: Decimal;
        TotalSaving: Decimal;
        AvailableSharesd: Decimal;
        Funeral: Decimal;
        Gnljnline: Record "Gen. Journal Line";
        ClosureAccounts: Record "Account Closure Line";
        AvailableShares: Decimal;
        JournalPosting: Codeunit "Journal Posting";
        ProdutFactory: Record "Product Factory";
        AcctType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        AccNo: Code[10];
        BalAccNo: Code[10];
        Amt: Decimal;
        LineNo: Integer;
        Txt0004: label 'Member closure';
        SavingsAccounts: Record "Savings Accounts";
        Loans: Record Loans;
        RecoverLoan: Boolean;
        Interest: Decimal;
        LRepayment: Decimal;
        Txt0005: label 'Interest Recovery from deposits';
        Txt0006: label 'Principle Recovery from deposits';
        Txt0007: label 'Member Withdrawal Account No';
        Txt0008: label 'Funeral Expenses';
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        Txt0000: label 'Checkoff has been posted';
        MemberwithdrawalNotice: Record "Member withdrawal Notice";
        TCharges: Decimal;
        ChargeAmount: Decimal;
        TransactionTypes: Record "Transaction Types";
        Txt0001: label 'Excise Duty';
        Membershipclosure: Record "Membership closure";
        Txt0002: label 'Member cannot close the account before clearing the loans';
        UserSetup: Record "User Setup";
        Dim1: Code[10];
        Dim2: Code[10];
        Txt0009: label 'Withdrawal Fee';
        AccountClosureFee: Decimal;
        Txt0010: label 'Account Closure Fee';
        "-": Integer;
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        Amount: array[2] of Decimal;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

