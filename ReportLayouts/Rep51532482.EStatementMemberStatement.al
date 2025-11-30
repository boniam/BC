
report 51532482 "E-Statement Member Statement"
{
    DefaultLayout = RDLC;
    RDLCLayout = '.alpackages/ReportLayouts/Member Statement-Refined.rdl';
    Caption = 'Member Statement';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.", "Date Filter";
            column(PrintedBy; UserId)
            {

            }
            column(TimeBy; Format(DT2Time(CurrentDateTime)))
            {

            }
            column(DateBy; Format(Today))
            {

            }
            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyAddress)
            {
            }
            column(CompanyTelephone; CompanyTelephone)
            {
            }
            column(CommunicationOnline; CommunicationOnline)
            {
            }
            column(CompanyWebsite; CompanyInformation."Home Page")
            {
            }
            column(MobilePhoneNo_Members; Members."Mobile Phone No")
            {
            }
            // column(PayrollStaffNo_Members; Members."Payroll/Staff No.")
            // {
            // }
            column(IDNo_Members; Members."ID No.")
            {
            }
            column(No_Members; Members."No.")
            {
            }
            column(MSection; MSection)
            {
            }
            column(Name_Members; Salutation + '. ' + Members.Name)
            {
            }
            column(printedByCaption; printedByCaption)
            {
            }
            column(userIDName; userIDName)
            {

            }
            dataitem("Product Factory"; "Product Factory")
            {
                DataItemTableView = where("Product Class Type" = const(Savings), "Product ID" = filter(<> 'REG'));
                column(ProductID_ProductFactory; "Product Factory"."Product ID")
                {
                }
                column(ProductDescription_ProductFactory; "Product Factory"."Product Description")
                {
                }
                dataitem("Savings Accounts"; "Savings Accounts")
                {
                    DataItemLink = "Product Type" = FIELD("Product ID");
                    column(No_SavingsAccounts; "Savings Accounts"."No.")
                    {
                    }
                    dataitem("Savings Ledger Entry"; "Savings Ledger Entry")
                    {
                        DataItemLink = "Customer No." = FIELD("No."),
                                        "Date Filter" = FIELD("Date Filter");
                        DataItemTableView = SORTING("Customer No.", "Posting Date", "Currency Code.")
                                            WHERE(Reversed = CONST(false));
                        column(ProductID; "Product Factory"."Product ID")
                        {
                        }
                        column(CustomerNo_SavingsLedgerEntry; "Savings Ledger Entry"."Customer No.")
                        {
                        }
                        column(ProductDescription; "Product Factory"."Product Description")
                        {
                        }
                        column(PostingDate_SavingsLedgerEntry; "Savings Ledger Entry"."Posting Date")
                        {
                        }
                        column(DocumentNo_SavingsLedgerEntry; "Savings Ledger Entry"."Document No.")
                        {
                        }
                        // column(Description_SavingsLedgerEntry; SavingsLedgerEntryDescription)
                        // {
                        // }
                        column(Description_SavingsLedgerEntry; "Savings Ledger Entry".Description)
                        {
                        }
                        column(AmountLCY_SavingsLedgerEntry; "Savings Ledger Entry"."Amount (LCY)")
                        {
                        }
                        column(DebitAmountLCY_SavingsLedgerEntry; "Savings Ledger Entry"."Debit Amount (LCY)")
                        {
                        }
                        column(CreditAmountLCY_SavingsLedgerEntry; "Savings Ledger Entry"."Credit Amount (LCY)")
                        {
                        }
                        column(RunBal; RunBal)
                        {
                        }
                        column(BalanceBF; BalanceBF)
                        {
                        }

                        trigger OnAfterGetRecord()
                        var
                        //    BosaReceiptTransactions: Record "Bosa Receipt Transactions";
                        begin
                            //Allen
                            // BosaReceiptTransactions.Reset();
                            // BosaReceiptTransactions.SetRange(No, "Savings Ledger Entry"."Document No.");
                            // BosaReceiptTransactions.SetRange(Type, BosaReceiptTransactions.Type::"Credit Cheque");
                            // if BosaReceiptTransactions.FindFirst() then begin
                            //     SavingsLedgerEntryDescription := Format(BosaReceiptTransactions.Type) + '-' + BosaReceiptTransactions."Cheque No";
                            // end else
                            //     SavingsLedgerEntryDescription := "Savings Ledger Entry".Description;

                            //End
                            RunBal += ("Savings Ledger Entry"."Amount (LCY)" * -1);
                        end;

                        trigger OnPreDataItem()
                        begin
                            RunBal := 0;
                            RunBal := BalanceBF;


                            if DateFilter <> '' then
                                "Savings Ledger Entry".SetFilter("Posting Date", DateFilter);
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if DateFilterBF <> '' then begin

                            SavAcc.Reset;
                            SavAcc.SetRange("No.", "Savings Accounts"."No.");
                            SavAcc.SetFilter("Date Filter", DateFilterBF);
                            if SavAcc.FindFirst then begin
                                SavAcc.CalcFields("Balance (LCY)");
                                BalanceBF := SavAcc."Balance (LCY)";
                            end;
                            "Savings Accounts".SetFilter("Date Filter", DateFilterBF);
                        end else begin
                            "Savings Accounts".SetFilter("Date Filter", StrSubstNo('..%1', Today));
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        BalanceBF := 0;
                        "Savings Accounts".SetRange("Member No.", Members."No.");
                    end;
                }
            }
            dataitem(LoanProduct; "Product Factory")
            {
                DataItemTableView = WHERE("Product Class Type" = CONST(Loan));
                column(ProductID_LoanProduct; LoanProduct."Product ID")
                {
                }
                column(ProductDescription_LoanProduct; LoanProduct."Product Description")
                {
                }
                dataitem(Loans; Loans)
                {
                    DataItemLink = "Loan Product Type" = FIELD("Product ID");
                    RequestFilterFields = "Outstanding Balance";

                    column(LoanProductType_Loans; Loans."Loan Product Type")
                    {
                    }
                    column(ApprovedAmount_Loans; Loans."Approved Amount")
                    {
                    }
                    column(DisbursementDate_Loans; Loans."Disbursement Date")
                    {
                    }
                    column(LoanProductTypeName_Loans; Loans."Loan Product Type Name")
                    {
                    }
                    column(LoanNo_Loans; Loans."Loan No.")
                    {
                    }
                    column(Installments_Loans; Loans.Repayment)
                    {
                    }
                    dataitem("Credit Ledger Entry"; "Credit Ledger Entry")
                    {
                        DataItemLink = "Loan No" = FIELD("Loan No.");
                        // "Posting Date" = FIELD("Date Filter"); -- adding this does not filter well
                        // DataItemTableView = SORTING("Loan No", "Posting Date", "Transaction Type")
                        //                 ORDER(Ascending)
                        //                 WHERE("Transaction Type" = FILTER(Loan | Repayment | "Interest Due" | "Interest Paid" | "Admin Fee Due" | "Admin Fee Paid" | "Stamp Duty Due" | "Stamp Duty Paid"),
                        //                       Reversed = CONST(false),
                        //                       "Document No." = FILTER(<> 'INTDUE-AUG 2017'));
                        column(CustomerNo_CreditLedgerEntry; "Credit Ledger Entry"."Customer No.")
                        {
                        }
                        column(PostingDate_CreditLedgerEntry; "Credit Ledger Entry"."Posting Date")
                        {
                        }
                        column(DocumentNo_CreditLedgerEntry; "Credit Ledger Entry"."Document No.")
                        {
                        }
                        column(Description_CreditLedgerEntry; "Credit Ledger Entry".Description)
                        {
                        }
                        column(DebitAmountLCY_CreditLedgerEntry; "Credit Ledger Entry"."Debit Amount (LCY)")
                        {
                        }
                        column(CreditAmountLCY_CreditLedgerEntry; "Credit Ledger Entry"."Credit Amount (LCY)")
                        {
                        }
                        column(AmountLCY_CreditLedgerEntry; "Credit Ledger Entry"."Amount (LCY)")
                        {
                        }
                        column(LoanNo_CreditLedgerEntry; "Credit Ledger Entry"."Loan No")
                        {
                        }
                        column(TransactionType_CreditLedgerEntry; "Credit Ledger Entry"."Transaction Type")
                        {
                        }
                        column(LoansRunBal; RunBal)
                        {
                        }
                        column(LoansBalanceBF; BalanceBF)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            RunBal += ("Credit Ledger Entry"."Amount (LCY)");
                        end;

                        trigger OnPreDataItem()
                        begin
                            RunBal := 0;
                            RunBal := BalanceBF;
                            if DateFilter <> '' then
                                "Credit Ledger Entry".SetFilter("Posting Date", DateFilter);
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if DateFilterBF <> '' then begin

                            LRec.Reset;
                            LRec.SetRange("Loan No.", Loans."Loan No.");
                            LRec.SetFilter("Date Filter", DateFilterBF);
                            // if LRec.FindFirst then begin
                            //     LRec.CalcFields("Total Outstanding Balance");
                            //     BalanceBF := LRec."Total Outstanding Balance";
                            // end;

                            Loans.SetFilter("Date Filter", DateFilterBF);
                        end else begin
                            Loans.SetFilter("Date Filter", StrSubstNo('..%1', Today));
                        end;


                    end;

                    trigger OnPreDataItem()
                    begin
                        BalanceBF := 0;
                        Loans.SetRange("Member No.", Members."No.");
                    end;
                }
            }
            trigger OnAfterGetRecord()
            begin
                GeneralSetUp.Get();
                CompanyInformation.Get();

                Member.Reset;
                Member.SetRange("No.", Members."No.");
                if Member.Find('-') then begin
                    varTempBlob.CreateOutStream(OStream, TextEncoding::UTF8);

                    RecRef.GetTable(Members);
                   // Report.SaveAs(Report::"Member Statement Refined", '', REPORTFORMAT::Pdf, OStream, RecRef);
                    varTempBlob.CreateInStream(IStream, TextEncoding::UTF8);
                    vConvertedContent := varBase64Conversion.ToBase64(IStream);
                    Recipients.Add(Member."E-Mail");
                    Subject := CompanyName + ' COUNTER SERVICE STATEMENT';
                    Body := '<HR><br><br>Dear ' + Member."First Name" + ' ,<br><br>'
                    + 'Thank you for your continued patronage of ' + CompanyName
                    + ' <br><br>Your eStatement is attached and is ready for viewing. You can save, view and print it at your own convenience.'
                    + '<br>You can also access our services through Web portal.' + '<p>Kindly note this is an automated delivery system; do not reply to this email address.</p>'
                    + '<br>For any queries kindly contact Customer Service on phone number: ' + CompanyInformation."Phone No." + '</br>'
                    + 'Email:' + CompanyInformation."E-Mail"
                    + '<p>Best Regards' + '<br>' + CompanyName + '</p>';

                    EmailMessage.Create(Recipients, Subject, Body, true);
                    EmailMessage.AddAttachment('Counter Service Statement.pdf', 'pdf', vConvertedContent);
                    Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                end;

            end;


            trigger OnPreDataItem()
            begin
                if not GuiAllowed then begin
                    printedByCaption := '';
                    userIDName := '';
                end;

                if Members.GetFilter("Date Filter") <> '' then begin
                    DateFilter := Members.GetFilter("Date Filter");
                    if CopyStr(DateFilter, 1, 2) <> '..' then begin
                        DateFilterBF := '..' + Format(CalcDate('-1D', Members.GetRangeMin("Date Filter")));
                    end;
                end;


                if CompanyInformation.Get then
                    CompanyInformation.CalcFields(CompanyInformation.Picture);
                CompanyAddress := CompanyInformation.Address + ' - ' + CompanyInformation."Post Code";
                CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No.";
                CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail";
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        MSection: Text;
        RunBal: Decimal;
        BalanceBF: Decimal;
        DateFilter: Text;
        SavAcc: Record "Savings Accounts";
        DateFilterBF: Text;
        LRec: Record Loans;
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        printedByCaption: Text;
        userIDName: Text;
        SavingsLedgerEntryDescription: Text;
        Member: Record Members;
        GeneralSetUp: Record "General Set-Up";
        RecRef: RecordRef;
        IStream: InStream;
        OStream: OutStream;
        Recipients: List of [Text];
        CCRecipients: List of [Text];
        BccRecipients: List of [Text];
        Subject: Text;
        Body: Text;
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        vConvertedContent: text;
        varTempBlob: CodeUnit "Temp Blob";
        varBase64Conversion: CodeUnit "Base64 Convert";
}