#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532249 "Savings Account Card"
{
    Caption = 'Savings Account Card';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Approve,Request Approval';
    RefreshOnActivate = true;
    SourceTable = "Savings Accounts";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field("Old Account No"; Rec."Old Account No")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                // field("Finger Print Registered"; Rec."Finger Print Registered")
                // {
                //     ApplicationArea = All;
                // }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    Caption = 'Farm/Staff No.';
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field("Pledge Amount"; Rec."Pledge Amount")
                {
                    ApplicationArea = All;
                }
                field("Product Category"; Rec."Product Category")
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                }
                field("Send Statement Freq."; Rec."Send Statement Freq.")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    OptionCaption = ' ,New,Active,Dormant,Frozen,Withdrawal Application,Withdrawn,Deceased,Defaulter,Closed';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }
                field("Block Reason"; Rec."Block Reason")
                {
                    ApplicationArea = All;
                }
                field("Loan Disbursement Account"; Rec."Loan Disbursement Account")
                {
                    ApplicationArea = All;
                }
                field("Status Change Statistics"; Rec."Status Change Statistics")
                {
                    ApplicationArea = All;
                }
                field(Occupation; Rec.Occupation)
                {
                    ApplicationArea = All;
                }
                field("Business Location"; Rec."Business Location")
                {
                    ApplicationArea = All;
                }
                field("Business Postal Address"; Rec."Business Postal Address")
                {
                    ApplicationArea = All;
                }
                field("License No"; Rec."License No")
                {
                    ApplicationArea = All;
                }
                field("Signature Authority/Mandate"; Rec."Signature Authority/Mandate")
                {
                    ApplicationArea = All;
                    OptionCaption = ',All Of Us Jointly,Any Three to sign,Any Two to Sign,Others(Specify)';
                }
                field("Signing Instructions"; Rec."Signing Instructions")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; Rec."Outstanding Interest")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Balance (LCY)"; Rec."Balance (LCY)")
                {
                    ApplicationArea = All;
                    Visible = false;

                    trigger OnDrillDown()
                    var
                        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
                        CustLedgEntry: Record "Cust. Ledger Entry";
                    begin
                        /*DtldCustLedgEntry.SETRANGE("Customer No.","No.");
                        COPYFILTER("Global Dimension 1 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 1");
                        COPYFILTER("Global Dimension 2 Filter",DtldCustLedgEntry."Initial Entry Global Dim. 2");
                        COPYFILTER("Currency Filter",DtldCustLedgEntry."Currency Code");
                        CustLedgEntry.DrillDownOnEntries(DtldCustLedgEntry);
                        */

                    end;
                }
                field("ATM No."; Rec."ATM No.")
                {
                    ApplicationArea = All;
                }
                field("Last Transaction Date"; Rec."Last Transaction Date")
                {
                    ApplicationArea = All;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                }
                field("Last Withdrawal Date"; Rec."Last Withdrawal Date")
                {
                    ApplicationArea = All;
                }
                field("Employer Account No"; Rec."Employer Account No")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
            }
            group("Fixed Deposit")
            {
                Caption = 'Fixed Deposit';
                Visible = IsFixedDeposit;
                field("Registration Date"; Rec."Registration Date")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit Type"; Rec."Fixed Deposit Type")
                {
                    ApplicationArea = All;
                }
                field("FD Duration"; Rec."FD Duration")
                {
                    ApplicationArea = All;
                    Caption = 'FD Duration';
                }
                field("Fixed Deposit Status"; Rec."Fixed Deposit Status")
                {
                    ApplicationArea = All;
                }
                field("FD Maturity Date"; Rec."FD Maturity Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("FD Date Renewed"; Rec."FD Date Renewed")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Neg. Interest Rate"; Rec."Neg. Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("FD Maturity Instructions"; Rec."FD Maturity Instructions")
                {
                    ApplicationArea = All;
                }
                field("Savings Account No."; Rec."Savings Account No.")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit cert. no"; Rec."Fixed Deposit cert. no")
                {
                    ApplicationArea = All;
                }
                field("Fixed Deposit Amount"; Rec."Fixed Deposit Amount")
                {
                    ApplicationArea = All;
                }
                field("Interest Earned"; Rec."Interest Earned")
                {
                    ApplicationArea = All;
                }
            }
            group(Communication)
            {
                Caption = 'Communication';
                Editable = false;
                Visible = false;
                field("Office Telephone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                    Caption = 'Office Telephone No.';
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field(Nationality; Rec."Country/Region Code")
                {
                    ApplicationArea = All;
                    Caption = 'Nationality';
                }
                field("Current Address"; Rec."Current Address")
                {
                    ApplicationArea = All;
                }
                field("Home Address"; Rec."Home Address")
                {
                    ApplicationArea = All;
                }
                field("E-Mail"; Rec."E-Mail")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
            }
            group(Hide)
            {
                Caption = 'Hide';
                Editable = true;
                Visible = true;
                field(Control75; Rec.Hide)
                {
                    ApplicationArea = All;
                }
            }
            group(Sweeping)
            {
                Caption = 'Sweeping';
                field("Enable Sweeping"; Rec."Enable Sweeping")
                {
                    ApplicationArea = All;
                }
                field("External Account No"; Rec."External Account No")
                {
                    ApplicationArea = All;
                }
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                }
            }
            group(Trans)
            {
                Caption = 'Trans';
                field(Savacc; Rec."Savings Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Savings Account No';
                }
                field("Amount to Transfer"; Rec."Amount to Transfer")
                {
                    ApplicationArea = All;
                }
                field(monthlycont; Rec."Pledge Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Monthly Contribution';
                }
            }
            group("Foreign Currency")
            {
                Caption = 'Foreign Currency';
                Visible = false;
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
            }
        }
        area(factboxes)
        {
            part(Control12; "CRM Statistics FactBox")
            {
                SubPageLink = "No." = field("No.");
                Visible = CRMIsCoupledToRecord;
            }
            // part(Control11; "Social Listening FactBox")
            // {
            //     SubPageLink = "Source Type" = const(Customer),
            //                   "Source No." = field("No.");
            //     Visible = SocialListeningVisible;
            // }
            // part(Control10; "Social Listening Setup FactBox")
            // {
            //     SubPageLink = "Source Type" = const(Customer),
            //                   "Source No." = field("No.");
            //     UpdatePropagation = Both;
            //     Visible = SocialListeningSetupVisible;
            // }
            part(Control9; "Sales Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                Visible = false;
            }
            part(Control8; "Sales Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                Visible = false;
            }
            part(Control7; "Savings Statistics FactBox")
            {
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                Visible = true;
            }
            part(Control6; "Dimensions FactBox")
            {
                SubPageLink = "Table ID" = const(18),
                              "No." = field("No.");
                Visible = false;
            }
            part(Control5; "Service Hist. Sell-to FactBox")
            {
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                Visible = false;
            }
            part(Control4; "Service Hist. Bill-to FactBox")
            {
                SubPageLink = "No." = field("No."),
                              "Currency Filter" = field("Currency Filter"),
                              "Date Filter" = field("Date Filter"),
                              "Global Dimension 1 Filter" = field("Global Dimension 1 Filter"),
                              "Global Dimension 2 Filter" = field("Global Dimension 2 Filter");
                Visible = false;
            }
            part(WorkflowStatus; "Workflow Status FactBox")
            {
                Editable = false;
                Enabled = false;
                ShowFilter = false;
                Visible = ShowWorkflowStatus;
            }
            systempart(Control2; Links)
            {
                Visible = true;
            }
            systempart(Control1; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Customer")
            {
                Caption = '&Customer';
                Image = Customer;
                action(ApprovalEntries)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            }
        }
        area(processing)
        {
            group(Process)
            {
                Caption = 'Process';
                action("Transfer Funds ")
                {
                    ApplicationArea = All;
                    Image = TransferFunds;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //Transfer Funds


                        if (Rec."Product Type" <> '804') or (Rec."Product Type" <> '807') then
                            Error('Sorry process not available for this account, kinldy use the account transfer');

                        Temp.Get(UserId);

                        Jtemplate := Temp."Transfer Journal Template";
                        JBatch := Temp."Transfer Journal Batch";


                        if Jtemplate = '' then begin
                            Error(Text0001);
                        end;

                        if JBatch = '' then begin
                            Error(Text0002);
                        end;

                        Rec.CalcFields(Rec."Balance (LCY)");


                        Rec.TestField(Rec."Savings Account No.");
                        if Rec."Product Type" <> '807' then
                            Rec.TestField(Rec."Amount to Transfer");
                        Rec.TestField(Rec."Registration Date");

                        if Confirm('Are you sure you want to transfer fund from this account to the main account?', false) = false then
                            exit;

                        if AccountTypes.Get(Rec."Product Type") then begin

                            GenJournalLine.Reset;
                            GenJournalLine.SetRange(GenJournalLine."Journal Template Name", Jtemplate);
                            GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                            if GenJournalLine.Find('-') then
                                GenJournalLine.DeleteAll;

                            if AccountTypes."Product ID" = '807' then begin


                                //Amount
                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := Rec."Balance (LCY)";
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":='2-13-001090';
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Msingi Mbora Savings';
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."Savings Account No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := Rec."Balance (LCY)" * -1;
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":='2-13-001090';
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Msingi Mbora Savings';
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;



                                CommMbora := Rec."Balance (LCY)" * 0.02;

                                //Commision

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."Savings Account No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := CommMbora;
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := '2-13-001013';
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Commission on withdrawal';
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                CountNo := 0;
                                IntForf := 0;

                                IntBuffer.Reset;
                                IntBuffer.SetRange(IntBuffer."Account No", Rec."No.");
                                //IntBuffer.SETRANGE(IntBuffer.Transferred,FALSE);
                                if IntBuffer.Find('-') then begin
                                    repeat
                                        IntForf := IntForf + IntBuffer."Interest Amount";
                                        CountNo := CountNo + 1;
                                    until IntBuffer.Next = 0;
                                end;



                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."Savings Account No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := IntForf;
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := '1-11-000013';
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Forfeited Interest';
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                InsurancePrem := CountNo * Rec."Pledge Amount";


                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."Savings Account No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := InsurancePrem;
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := '2-13-001013';
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Insurance Premium';
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                IntBuffer.Reset;
                                IntBuffer.SetRange(IntBuffer."Account No", Rec."No.");
                                IntBuffer.SetRange(IntBuffer.Transferred, false);
                                if IntBuffer.Find('-') then begin
                                    repeat
                                        IntBuffer.Transferred := true;
                                        IntBuffer.Modify;
                                    until IntBuffer.Next = 0;
                                end;

                            end else begin
                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."Savings Account No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Description := 'Funds Transfer';
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := Rec."Amount to Transfer";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                GenJournalLine."External Document No." := Rec."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Rec."Savings Account No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Description := 'Funds Transfer';
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := -Rec."Amount to Transfer";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Penalty charge
                                LastWithdrawalDate := Rec."Registration Date";
                                if Rec."Product Type" = '804' then begin
                                    if Rec."Last Withdrawal Date" <> 0D then
                                        LastWithdrawalDate := Rec."Last Withdrawal Date";
                                end;

                                //Bett
                                if Rec."Last Withdrawal Date" <> 0D then
                                    LastWithdrawalDate := Rec."Last Withdrawal Date";

                                if Rec."Product Type" = '804' then begin

                                    if Confirm('Do you want to effect penalty on this account?', false) = true then begin

                                        if AccountTypes."Savings Withdrawal penalty" > 0 then begin
                                            if (CalcDate(AccountTypes."Savings Duration", LastWithdrawalDate) > Today) then begin
                                                AccountTypes.TestField(AccountTypes."Savings Penalty Account");
                                                //check balance
                                                if Rec."Balance (LCY)" < (Rec."Amount to Transfer" + AccountTypes."Savings Withdrawal penalty" + AccountTypes."Minimum Balance") then
                                                    Error('This will lead to account being elow minimum balance due to penalty');

                                                LineNo := LineNo + 10000;

                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := JBatch;
                                                GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                                GenJournalLine."External Document No." := Rec."No.";
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Rec."No.";
                                                GenJournalLine."Posting Date" := Today;
                                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount := AccountTypes."Savings Withdrawal penalty";
                                                //ROUND("Amount to Transfer"*(AccountTypes."Savings Withdrawal penalty"/100),1,'>');
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                GenJournalLine."Bal. Account No." := AccountTypes."Savings Penalty Account";
                                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine.Description := 'Withdrawal Penalty';
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                            end;
                                        end;
                                    end;
                                end;



                                if Rec."Product Type" <> '804' then begin


                                    if AccountTypes."Savings Withdrawal penalty" > 0 then begin
                                        if (CalcDate(AccountTypes."Savings Duration", LastWithdrawalDate) > Today) then begin

                                            AccountTypes.TestField(AccountTypes."Savings Penalty Account");
                                            //check balance
                                            if Rec."Balance (LCY)" < (Rec."Amount to Transfer" +/*AccountTypes."Savings Withdrawal penalty"*/+AccountTypes."Minimum Balance") then
                                                Error('This will lead to account being elow minimum balance due to penalty');

                                            LineNo := LineNo + 10000;

                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := JBatch;
                                            GenJournalLine."Document No." := 'TR-' + Rec."No.";
                                            GenJournalLine."External Document No." := Rec."No.";
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Rec."No.";
                                            GenJournalLine."Posting Date" := Today;
                                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                                            GenJournalLine.Amount := AccountTypes."Savings Withdrawal penalty";
                                            //ROUND("Amount to Transfer"*(AccountTypes."Savings Withdrawal penalty"/100),1,'>');
                                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                            GenJournalLine."Bal. Account No." := AccountTypes."Savings Penalty Account";
                                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine.Description := 'Withdrawal Penalty';
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                        end;
                                    end;
                                end;
                            end;

                            //Penalty charge

                            //Penalty charge


                            //Post New
                            GenJournalLine.Reset;
                            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                            GenJournalLine.SetRange("Journal Batch Name", JBatch);
                            if GenJournalLine.Find('-') then begin
                                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                            end;
                            //Post New

                            Rec."Last Withdrawal Date" := Today;
                            Rec."Amount to Transfer" := 0;
                            Rec.Modify;

                            Message('Funds transfered successfully.');

                        end;
                        //Transfer Funds

                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                Image = SendApprovalRequest;
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //IF ApprovalsMgmt.CheckCustomerApprovalsWorkflowEnabled(Rec) THEN
                        //  ApprovalsMgmt.OnSendCustomerForApproval(Rec);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalsMgmt.OnCancelCustomerApprovalRequest(Rec);
                    end;
                }
            }
            group(Reports)
            {
                Caption = 'Reports';
            }
            action(Statement)
            {
                ApplicationArea = All;
                Image = Customer;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    SavingsAccounts: Record "Savings Accounts";
                begin
                    if UserSetup.Get(UserId) then begin
                        // MESSAGE('st');
                        if UserSetup."View Savings Statement" = true then begin
                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange(SavingsAccounts."No.", Rec."No.");
                            if SavingsAccounts.Find('-') then
                                Report.Run(39004257, true, false, SavingsAccounts);
                        end else
                            Error('You are not allowed to view statement');
                    end;

                    // SavingsAccounts.RESET;
                    // SavingsAccounts.SETFILTER(SavingsAccounts."Payroll/Staff No./Farm No.",'<>%1','*MM');
                    // IF SavingsAccounts.FIND('-') THEN BEGIN
                    //  SavingsAccounts.RESET;
                    //     SavingsAccounts.SETRANGE(SavingsAccounts."No.","No.");
                    //     IF SavingsAccounts.FIND('-') THEN
                    //       REPORT.RUN(39004257,TRUE,FALSE,SavingsAccounts);
                    // END ELSE BEGIN
                    // IF UserSetup.GET(USERID) THEN BEGIN
                    //  IF (UserSetup."Staff/Farm No" = "Payroll/Staff No./Farm No.") THEN BEGIN
                    //     SavingsAccounts.RESET;
                    //     SavingsAccounts.SETRANGE(SavingsAccounts."No.","No.");
                    //     IF SavingsAccounts.FIND('-') THEN
                    //       REPORT.RUN(39004257,TRUE,FALSE,SavingsAccounts);
                    //         END  ELSE BEGIN
                    //           IF UserSetup.GET(USERID) THEN BEGIN
                    //             IF UserSetup."Staff/Farm No"<> "Payroll/Staff No./Farm No." THEN BEGIN
                    //               IF UserSetup."Allow Viewing of SavingsAccts"=TRUE THEN BEGIN
                    //               SavingsAccounts.RESET;
                    //               SavingsAccounts.SETRANGE(SavingsAccounts."No.","No.");
                    //               IF  SavingsAccounts.FIND('-') THEN
                    //               REPORT.RUN(39004257, TRUE,FALSE,SavingsAccounts)
                    //              ELSE
                    //                 IF UserSetup.GET(USERID) THEN BEGIN
                    //                   IF UserSetup."Staff/Farm No"<> "Payroll/Staff No./Farm No." THEN  BEGIN
                    //                     IF UserSetup."Allow Viewing of SavingsAccts"= FALSE THEN
                    //                ERROR('You do not have permissions to view this account information.')
                    // END;
                    // END;
                    // END;
                    // END;
                    // END;
                    // END;
                    // END;
                    // END
                end;
            }
            action("Process Fixed")
            {
                ApplicationArea = All;
                Enabled = IsFixedDeposit;
                Image = "Report";
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //52018503

                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange(SavingsAccounts."No.", Rec."No.");
                    if SavingsAccounts.Find('-') then
                        Report.Run(52018503, true, false, SavingsAccounts);
                end;
            }
            action("Fixed Deposit History")
            {
                ApplicationArea = All;
                Enabled = IsFixedDeposit;
                Image = Splitlines;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "Fixed Deposit History";
                RunPageLink = "Account No." = field("No.");
            }
            action(Signatories)
            {
                ApplicationArea = All;
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Signatories List";
                RunPageLink = "Account No" = field("Member No.");
            }
            action("Picture & Signature")
            {
                ApplicationArea = All;
                Image = Signature;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ProductTypeID: Code[20];
                    IDNumber: Code[20];
                    ImageData: Record "Image Data";
                begin
                    case Rec."Product Category" of
                        Rec."product category"::"Junior Savings":
                            begin
                                if (Rec."Birth Certificate No." <> '') or (Rec."Passport No." = '') then
                                    ProductTypeID := Rec."Birth Certificate No.";
                                if (Rec."Birth Certificate No." = '') or (Rec."Passport No." <> '') then
                                    ProductTypeID := Rec."Passport No.";
                                if (Rec."Birth Certificate No." <> '') or (Rec."Passport No." <> '') then
                                    ProductTypeID := Rec."Birth Certificate No.";
                            end;
                    end;

                    if Rec."Member No." = '' then
                        IDNumber := ProductTypeID
                    else
                        IDNumber := Rec."Member No.";

                    ImageData.Reset;
                    ImageData.SetRange(ImageData."Member No", IDNumber);
                    if ImageData.Find('-') then begin
                        Page.Run(39004264, ImageData);
                    end;
                end;
            }
            action("Fixed Deposit Certificate")
            {
                ApplicationArea = All;
                Enabled = IsFixedDeposit;
                Image = FixedAssets;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    if Rec."Product Category" <> Rec."product category"::"Fixed Deposit" then
                        Error('Only applicable to fixed deposit');

                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange(SavingsAccounts."No.", Rec."No.");
                    if SavingsAccounts.Find('-') then
                        Report.Run(/*52018504*/39004269, true, false, SavingsAccounts);

                end;
            }
            action(SendText)
            {
                ApplicationArea = All;

                trigger OnAction()
                var
                    SavingsAccounts: Record "Savings Accounts";
                    ReturndFieldName: Text;
                    Separator: Text;
                    Value: Text;
                    WorkString: Text;
                    String1: Text;
                    String2: Text;
                    String3: Text;
                    String4: Text;
                    String5: Text;
                    SetupCode: Text;
                    MsgBodyCode: Text;
                    RegistrationMngt: Codeunit "Registration Process";
                    SendSms: Codeunit SendSms;
                    ActualMsg: Text[130];
                    PeriodicActivities: Codeunit "Periodic Activities";
                    Times: Integer;
                    NumberOccr: Integer;
                    MsgBodyCode2: Text;
                    Pos: Integer;
                    i: Integer;
                    NumberOccr1: Integer;
                begin
                    //Get the Field Name----------|
                    ReturndFieldName := SavingsAccounts.GetSMSFieldName(SavingsAccounts);

                    //STRLEN(DELCHR(ReturndFieldName, '<=>', DELCHR(ReturndFieldName,'<=>', '[')));
                    Times := StrLen(DelChr(ReturndFieldName, '=', DelChr(ReturndFieldName, '=', '[')));

                    //Split the Field Name--------|

                    //IF Times>0 THEN BEGIN
                    //  REPEAT

                    String1 := PeriodicActivities.Token(ReturndFieldName, '[');
                    if String1 <> '' then begin

                        //Get the Code----------------|
                        SetupCode := SavingsAccounts.GetSMSCode(SavingsAccounts, String1);

                        //Get the SMS Codes-----------|
                        MsgBodyCode := SavingsAccounts.GetSMSFormat();
                        NumberOccr := StrLen(DelChr(MsgBodyCode, '=', DelChr(MsgBodyCode, '=', ']')));
                        //IF NumberOccr=2 THEN


                        //MESSAGE('%1 PLU First %2 Secpnd %3',NumberOccr,MsgBodyCode,MsgBodyCode2);


                        //NumberOccr...Start
                        NumberOccr1 := NumberOccr;

                        if NumberOccr > 0 then begin
                            repeat
                                Pos := StrPos(MsgBodyCode, '[');
                                MsgBodyCode := DelStr(MsgBodyCode, 1, Pos);

                                MsgBodyCode2 := PeriodicActivities.Token(MsgBodyCode, ']');

                                Message('After- %1', MsgBodyCode2);

                                //Get the actual Message
                                ActualMsg := SavingsAccounts.GetAcualSMSFormat();
                                //Validate
                                /*IF MsgBodyCode<>SetupCode THEN
                                  ERROR('Kindly check whethesr message body code and SMS Setup code are the same');
                                  */
                                NumberOccr := NumberOccr - 1;
                            until NumberOccr = 0;
                        end;
                        //NumberOccr End..
                    end;

                    //Process the SMS.------------|
                    //RegistrationMngt.SendSMS1(String1,MsgBodyCode,ActualMsg,Rec);

                end;
            }
            action("Recover Loans")
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnAction()
                begin
                    if not Confirm('Confirm Recovery of Loan') then exit;
                    //TODO MyComment := Window.InputBox('Enter the recovered Loan No. for' + Rec.Name, 'account:' + Rec."No.", '', 100, 100);
                    if MyComment = '' then Error('Kindly Enter Loan No. to be recovered');
                end;
            }
            action("Email Statement")
            {
                ApplicationArea = All;
                Image = Email;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange(SavingsAccounts."No.", Rec."No.");
                    if SavingsAccounts.Find('-') then
                        Report.Run(39004388, true, false, SavingsAccounts);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
    begin
        SetControlApprearance;

        StyleTxt := Rec.SetStyle;
        ShowWorkflowStatus := CurrPage.WorkflowStatus.Page.SetFilterOnWorkflowRecord(Rec.RecordId);
        CRMIsCoupledToRecord := CRMIntegrationEnabled and CRMCouplingManagement.IsRecordCoupledToCRM(Rec.RecordId);
        OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;

    trigger OnAfterGetRecord()
    begin
        StyleTxt := Rec.SetStyle;
        NewStr := '';
        if StrLen(Rec."ATM No.") > 4 then begin
            Str := (CopyStr(Rec."ATM No.", StrLen(Rec."ATM No.") - 3, 4));
            NewStr := 'xxxxxxxx' + Str;
        end;
    end;

    trigger OnInit()
    begin
        ContactEditable := true;
        MapPointVisible := true;
    end;

    trigger OnOpenPage()
    var
        MapMgt: Codeunit "Online Map Management";
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        Text001: label 'Message %1';
        Text002: label 'Message %1';
    begin
        if Rec.Blocked <> Rec.Blocked::" " then
            if Rec."Block Reason" <> '' then begin
                Message('The account has ever been blocked due to %1 . please contact sacco for further assistance', Rec."Block Reason");
            end;
        if not MapMgt.TestSetup then
            MapPointVisible := false;

        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        NewStr := '';
        if StrLen(Rec."ATM No.") > 4 then begin
            Str := (CopyStr(Rec."ATM No.", StrLen(Rec."ATM No.") - 3, 4));
            NewStr := 'xxxxxxxx' + Str;
        end;

        if Memb.Get(Rec."Member No.") then FingerPrintRegistered := Memb."Finger Print Registered";

        if Rec.Hide = true then begin
            if UserSetup.Get(UserId) then begin
                if UserSetup."Show Hidden" = false then
                    Error('You do not have permissions to view this account information.');
            end;
        end;

        //MK
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", Rec."No.");
        SavingsAccounts.SetFilter(SavingsAccounts."Payroll/Staff No./Farm No.", '%1', '*MM');
        if SavingsAccounts.Find('-') then begin
            if UserSetup.Get(UserId) then begin
                if UserSetup."Staff/Farm No" <> Rec."Payroll/Staff No./Farm No." then
                    if UserSetup."Allow Viewing of SavingsAccts" = false then
                        Error('You do not have permissions to view this account information.!')
            end else
                CurrPage.Editable := true;
        end;



        if UserSetup.Get(UserId) then begin
            if UserSetup."Allow Viewing of SavingsAccts" = true then
                CurrPage.Editable := true;
        end;




        // //MKEND
    end;

    var
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        CalendarMgmt: Codeunit "Calendar Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        StyleTxt: Text;
        [InDataSet]
        MapPointVisible: Boolean;
        [InDataSet]
        ContactEditable: Boolean;
        [InDataSet]
        SocialListeningSetupVisible: Boolean;
        [InDataSet]
        SocialListeningVisible: Boolean;
        CRMIntegrationEnabled: Boolean;
        CRMIsCoupledToRecord: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        IsFixedDeposit: Boolean;
        SavingsAccounts: Record "Savings Accounts";
        Str: Code[30];
        Position: Integer;
        Length: Integer;
        NewStr: Code[30];
        UserSetup: Record "User Setup";
        AccountTypes: Record "Product Factory";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        CommMbora: Decimal;
        IntForf: Integer;
        CountNo: Integer;
        IntBuffer: Record "Interest Buffer";
        InsurancePrem: Decimal;
        LastWithdrawalDate: Date;
        Temp: Record "Banking User Template";
        Jtemplate: Code[10];
        JBatch: Code[10];
        Text0001: label 'Ensure the Transfer Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Transfer Journal Batch is set up in Banking User Setup';
        // [RunOnClient]
        //TODO Window: dotnet Interaction;
        MyComment: Text;
        FingerPrintRegistered: Boolean;
        Memb: Record Members;

    local procedure SetControlApprearance()
    begin
        //SetSocialListeningFactboxVisibility;
        //ContactEditable := "Primary Contact No." = '';
        if Rec."Product Category" = Rec."product category"::"Fixed Deposit" then
            IsFixedDeposit := true
        else
            IsFixedDeposit := false;
    end;

    local procedure ContactOnAfterValidate()
    begin
        SetControlApprearance;
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
    //TODO SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        /////SocialListeningMgt.GetCustFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;
}

