#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532210 "Member Register"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Member Register.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.", "Single Party/Multiple", Status, "Employer Code", "Registration Date", "Group Account", "Global Dimension 1 Code", "Global Dimension 2 Code", Nationality;
            column(ReportForNavId_1; 1)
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
            column(No_Members; Members."No.")
            {
            }
            column(AccountType_Members; Members."Single Party/Multiple")
            {
            }
            column(Name_Members; Members.Name)
            {
            }
            column(GlobalDimension1Code_Members; Members."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Members; Members."Global Dimension 2 Code")
            {
            }
            column(RegistrationDate_Members; Members."Registration Date")
            {
            }
            column(EmployerCode_Members; Members."Employer Code")
            {
            }
            column(Nationality_Members; Members.Nationality)
            {
            }
            column(PayrollStaffNo_Members; Members."Payroll/Staff No./Farm No.")
            {
            }
            column(PhoneNo_Members; Members."Mobile Phone No")
            {
            }
            column(IDNumber_Members; Members."ID No.")
            {
            }
            column(BirthCertificateNo_Members; Members."Birth Certificate No.")
            {
            }
            column(DateofBirth_Members; Members."Date of Birth")
            {
            }
            column(Gender_Members; Members.Gender)
            {
            }
            column(GroupAccountNo_Members; Members."Group Account No.")
            {
            }
            column(SalespersonCode_Members; Members."Recruited By")
            {
            }
            column(MemberSegment_Members; Members."Member Segment")
            {
            }
            column(CreatedBy_Members; Members."Created By")
            {
            }
            column(Source_Members; Members.Source)
            {
            }
            column(Status_Members; Members.Status)
            {
            }
            column(SCount; SNo)
            {
            }
            column(MemberCategory_Members; Members."Member Category")
            {
            }
            column(AplhaDeposit; AplhaDeposit)
            {
            }
            column(SharesCapital; SharesCapital)
            {
            }
            column(RegFees; RegFees)
            {
            }
            column(ShortTLoans; ShortTLoans)
            {
            }
            column(LongTLoans; LongTLoans)
            {
            }
            column(TotalLoans; TotalLoans)
            {
            }
            column(BranchCode_Members; Members."Branch Code")
            {
            }
            column(TotalDebits; TotalDebits)
            {
            }
            column(TotalCredits; TotalCredits)
            {
            }
            column(SavBal; SavBal)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SNo += 1;
                TotalCredits := 0;
                TotalDebits := 0;
                SavBal := 0;

                SavAcc.Reset;
                SavAcc.SetRange("Member No.", Members."No.");
                SavAcc.SetRange("Product Category", SavAcc."product category"::" ");//AlphaDepositProduct);
                if SavAcc.Find('-') then begin
                    repeat
                        SavAcc.CalcFields(Balance, "Debit Amount (LCY)", "Credit Amount (LCY)");
                        SavBal += SavAcc.Balance;
                        TotalCredits += SavAcc."Credit Amount (LCY)";
                        TotalDebits += SavAcc."Debit Amount (LCY)";
                    until SavAcc.Next = 0;
                end;

                SavingAcc.Reset;
                SavingAcc.SetRange("Member No.", Members."No.");
                SavingAcc.SetRange("Product Type", 'UDF');//AlphaDepositProduct);
                if SavingAcc.Find('-') then begin
                    SavingAcc.CalcFields(Balance, "Debit Amount (LCY)", "Credit Amount (LCY)");
                    AplhaDeposit := SavingAcc.Balance;
                    // TotalCredits:=SavingAcc."Credit Amount (LCY)";
                    // TotalDebits:=SavingAcc."Debit Amount (LCY)";
                end;

                SavingAcc.Reset;
                SavingAcc.SetRange("Member No.", Members."No.");
                SavingAcc.SetRange("Product Type", 'SC');//SharesCapitalProduct);
                if SavingAcc.Find('-') then begin
                    SavingAcc.CalcFields(Balance);
                    SharesCapital := SavingAcc.Balance;
                end;

                SavingAcc.Reset;
                SavingAcc.SetRange("Member No.", Members."No.");
                SavingAcc.SetRange("Product Type", 'RFEE');//RegFeesProduct);
                if SavingAcc.Find('-') then begin
                    SavingAcc.CalcFields(Balance);
                    RegFees := SavingAcc.Balance;
                end;
                /*
              LoanAcc.RESET;
              LoanAcc.SETRANGE("Member No.","No.");
              LoanAcc.SETRANGE("Loan Span",LoanAcc."Loan Span"::"Short Term");
              IF LoanAcc.FIND('-') THEN
                BEGIN
                REPEAT
                LoanAcc.CALCFIELDS("Outstanding Balance");
                ShortTLoans:=ShortTLoans+LoanAcc."Outstanding Balance";
                UNTIL LoanAcc.NEXT=0;
                END;

              LoanAcc.RESET;
              LoanAcc.SETRANGE("Member No.","No.");
              LoanAcc.SETRANGE("Loan Span",LoanAcc."Loan Span"::"Long Term");
              IF LoanAcc.FIND('-') THEN
                BEGIN
                REPEAT
                LoanAcc.CALCFIELDS("Outstanding Balance");
                LongTLoans:=LongTLoans+LoanAcc."Outstanding Balance";
                UNTIL LoanAcc.NEXT=0;
                END;

              CreditAcc.RESET;
              CreditAcc.SETRANGE("Member No.","No.");
              IF CreditAcc.FIND('-') THEN
                  BEGIN
                  REPEAT
                  CreditAcc.CALCFIELDS(Balance);
                  TotalLoans:=TotalLoans+CreditAcc.Balance;
                  UNTIL CreditAcc.NEXT=0;
                  END;
                  */

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(AlphaDepositProduct; AlphaDepositProduct)
                {
                    ApplicationArea = All;
                    Caption = 'Non Withdrawable Deposit Code';
                    TableRelation = "Product Factory"."Product ID" where("Product Class Type" = filter(Savings));
                    Visible = false;
                }
                field(SharesCapitalProduct; SharesCapitalProduct)
                {
                    ApplicationArea = All;
                    Caption = 'Shares Capital Code';
                    TableRelation = "Product Factory"."Product ID" where("Product Class Type" = filter(Savings));
                    Visible = false;
                }
                field(RegFeesProduct; RegFeesProduct)
                {
                    ApplicationArea = All;
                    Caption = 'Registration Fees Code';
                    TableRelation = "Product Factory"."Product ID" where("Product Class Type" = filter(Savings));
                    Visible = false;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";
    end;

    var
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        SNo: Integer;
        SavingAcc: Record "Savings Accounts";
        CreditAcc: Record "Credit Accounts";
        LoanAcc: Record Loans;
        AplhaDeposit: Decimal;
        SharesCapital: Decimal;
        RegFees: Decimal;
        CreditLoans: Decimal;
        BankingLoans: Decimal;
        AlphaDepositProduct: Code[10];
        SharesCapitalProduct: Code[10];
        RegFeesProduct: Code[10];
        ShortTLoans: Decimal;
        LongTLoans: Decimal;
        TotalLoans: Decimal;
        TotalDebits: Decimal;
        TotalCredits: Decimal;
        SavBal: Decimal;
        SavAcc: Record "Savings Accounts";
}
