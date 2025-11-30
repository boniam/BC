#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532272 "CashierCredit Deposit Slip"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/CashierCredit Deposit Slip.rdlc';

    dataset
    {
        dataitem(Transactions;"Cashier Transactions")
        {
            DataItemTableView = sorting(No);
            RequestFilterFields = No;
            column(ReportForNavId_5806; 5806)
            {
            }
            column(NewStr;NewStr)
            {
            }
            column(NewStrAcName;NewStrAcName)
            {
            }
            column(Transactions_Transactions__Book_Balance_;Transactions."Book Balance")
            {
            }
            column(Transactions_No;Transactions.No)
            {
            }
            column(AccountNo;Transactions."Account No")
            {
            }
            column(AccountName;Transactions."Account Name")
            {
            }
            column(Amount;Transactions.Amount)
            {
            }
            column(PayrollNo;StaffNo)
            {
            }
            column(Prod_Name;ProductName)
            {
            }
            column(Transactions__Transaction_Date_;Transactions."Transaction Date")
            {
            }
            column(Transactions_Transactions__Transaction_Time_;Transactions."Transaction Time")
            {
            }
            column(TransactionDescription_Transactions;Transactions."Transaction Description")
            {
            }
            column(Transactions__Cheque_No_;Transactions."Cheque No")
            {
            }
            column(Transactions_Type;Transactions.Type)
            {
            }
            column(Narration;Narration)
            {
            }
            column(Tax;Tax)
            {
            }
            column(GD2Name;GD2Name)
            {
            }
            column(Duplicate;Duplicate)
            {
            }
            column(BranchCode;Transactions."Global Dimension 2 Code")
            {
            }
            column(CompanyInfo_Name;CompanyInfo.Name)
            {
            }
            column(Company_Address;CompanyInfo.Address)
            {
            }
            column(Co_phone;CompanyInfo."Phone No.")
            {
            }
            column(Company_Pic;CompanyInfo.Picture)
            {
            }
            column(NumberText;NumberText[1])
            {
            }
            column(Transactions_Transactions_Cashier;Transactions.Cashier)
            {
            }
            column(Amount_WithdrawnCaption;Amount_WithdrawnCaptionLbl)
            {
            }
            column(Book_Balance_Caption;Book_Balance_CaptionLbl)
            {
            }
            column(Transaction_No_Caption;Transaction_No_CaptionLbl)
            {
            }
            column(Account_No_Caption;Account_No_CaptionLbl)
            {
            }
            column(Account_Name_Caption;Account_Name_CaptionLbl)
            {
            }
            column(Date_Caption;Date_CaptionLbl)
            {
            }
            column(Time_Caption;Time_CaptionLbl)
            {
            }
            column(Transactions__Cheque_No_Caption;Transactions.FieldCaption(Transactions."Cheque No"))
            {
            }
            column(Member_No_Caption;Member_No_CaptionLbl)
            {
            }
            column(EmptyStringCaption;EmptyStringCaptionLbl)
            {
            }
            column(Signature_Caption;Signature_CaptionLbl)
            {
            }
            column(I_acknowledge_receipt_of_the_above_amountCaption;I_acknowledge_receipt_of_the_above_amountCaptionLbl)
            {
            }
            column(EmptyStringCaption_Control1000000048;EmptyStringCaption_Control1000000048Lbl)
            {
            }
            column(I_D_No_Caption;I_D_No_CaptionLbl)
            {
            }
            column(Availbal;Available_Balance_CaptionLbl)
            {
            }
            column(BookBal_;Book_Balance_Caption_Control1102760006Lbl)
            {
            }
            column(EmptyStringCaption_Control1102756001;EmptyStringCaption_Control1102756001Lbl)
            {
            }
            column(al;Name_CaptionLbl)
            {
            }
            column(Withdrawn_By_______________________________________Caption;Withdrawn_By_______________________________________CaptionLbl)
            {
            }
            column(You_were_served_by__Caption;You_were_served_by__CaptionLbl)
            {
            }
            column(THANK_YOUCaption;THANK_YOUCaptionLbl)
            {
            }
            column(Better_life_for_our_members_globallyCaption;Better_life_for_our_members_globallyCaptionLbl)
            {
            }
            column(Transactions_Transaction_Type;Transactions."Transaction Type")
            {
            }
            column(ExpectedMaturityDate;Transactions."Expected Maturity Date")
            {
            }
            column(ChequeNo_Transactions;Transactions."Cheque No")
            {
            }
            column(Cashier_Transactions;Transactions.Cashier)
            {
            }
            column(NumberText_1_;NumberText[1])
            {
            }
            column(SumTransactionCharges;SumTransactionCharges)
            {
            }
            column(AvailableBalance;Transactions."Available Balance")
            {
            }
            column(NewAvailable;Transactions."Available Balance"-(SumTransactionCharges+Transactions.Amount))
            {
            }
            column(Dublicate;Transactions.Dublicate)
            {
            }
            column(CashierName;CashierName)
            {
            }
            column(Charges;Charges)
            {
            }
            column(ExciseDuty;Charges*0.1)
            {
            }
            dataitem("Transaction Charges";"Transaction Charges")
            {
                DataItemLink = "Transaction Type"=field("Transaction Type");
                column(ReportForNavId_8541; 8541)
                {
                }
                column(Description;"Transaction Charges".Description)
                {
                }
                column(ChAmount;ChAmount)
                {
                }
                column(Transaction_Charges_Transaction_Type;"Transaction Charges"."Transaction Type")
                {
                }
                column(Transaction_Charges_Charge_Code;"Transaction Charges"."Charge Code")
                {
                }
            }

            trigger OnAfterGetRecord()
            var
                GLEntry: Record "G/L Entry";
                Asting: Text[100];
                WorkingString: Text[50];
                string1: Text[50];
                string2: Text[50];
                string3: Text[50];
            begin

                NewStr:='';
                NewStrAcName:='';
                if StrLen(Transactions."Account No")>4 then
                  begin
                  Str :=(CopyStr(Transactions."Account No",StrLen(Transactions."Account No") - 4,5));
                  NewStr:='xxxxxxxx'+Str;
                  end;
                          Asting:= ''; WorkingString:= ''; string1:=''; string2:= ''; string3:= '';;
                          Asting:=Transactions."Account Name";
                          WorkingString:= ConvertStr(Asting,' ',',');
                          string1:= SelectStr(1,WorkingString);
                          string2:= SelectStr(2,WorkingString);
                          string3:= SelectStr(2,WorkingString);
                          NewStrAcName:=string1+' '+'xxxx'+' '+'xxxx';

                StaffNo:='';
                ProductName:='';
                CashierName:='';
                GD2:='';
                GD2Name:='';
                Narration:= '';
                Tax:= 0;
                Amt:= 0;

                if Transactions.Dublicate=true then
                Duplicate:='DUPLICATE' else
                  Duplicate:='';
                Charges:=0;
                user.Reset;
                user.SetRange("User Name",UserId);
                if user.Find('-') then begin
                  CashierName:=user."Full Name";
                  end;

                GLEntry.Reset;
                GLEntry.SetRange("Document No.", Transactions.No);
                if GLEntry.FindFirst then begin
                  GLEntry.CalcSums("Credit Amount");
                  Amt:= GLEntry."Credit Amount";
                end;

                //calculate the charges
                SavingsLedgerEntry.Reset;
                SavingsLedgerEntry.SetRange("Customer No.",Transactions."Account No");
                SavingsLedgerEntry.SetRange("Document No.",Transactions.No);
                SavingsLedgerEntry.SetRange(SavingsLedgerEntry.Reversed,false);
                if SavingsLedgerEntry.FindSet then begin
                  SavingsLedgerEntry.CalcSums(Amount);
                  SumTransactionCharges := SavingsLedgerEntry.Amount - Transactions.Amount;
                 // MESSAGE('the trans charges are %1',SumTransactionCharges);
                  Charges:=((100*SumTransactionCharges)/110);
                end;

                Savings.Reset;
                Savings.SetRange(Savings."No.",Transactions."Account No");
                if Savings.Find('-') then begin
                  StaffNo:=Savings."Payroll/Staff No./Farm No.";
                  GD2:=Savings."Global Dimension 2 Code";
                  DimensionValue.Reset;
                  DimensionValue.SetRange(Code,GD2);
                  if DimensionValue.Find('-') then //GET(Savings."Global Dimension 2 Code")THEN
                  GD2Name:=DimensionValue.Name;
                  ProductName:=Savings."Product Name";
                end;

                if Transactions.Type = Transactions.Type::Other then begin
                  Narration:= Transactions.Remarks;
                  GLAcc.Reset;
                  GLAcc.SetRange("G/L Account No.",'500-100-701');
                  GLAcc.SetRange("Document No.",Transactions.No);
                  if GLAcc.FindLast then Tax:= Abs(GLAcc.Amount); Transactions.Amount:= Amt;

                end else Narration:= 'Loan Repayment';


                CheckReport.InitTextVariable();

                CheckReport.FormatNoText(NumberText,Transactions.Amount,'');
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get();
                CompanyInfo.CalcFields(CompanyInfo.Picture);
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
        Amount_WithdrawnCaptionLbl: label 'Amount Withdrawn';
        Book_Balance_CaptionLbl: label 'Book Balance:';
        Transaction_No_CaptionLbl: label 'Transaction No.';
        Account_No_CaptionLbl: label 'Account No:';
        Account_Name_CaptionLbl: label 'Account Name:';
        Date_CaptionLbl: label 'Date:';
        Time_CaptionLbl: label 'Time:';
        Member_No_CaptionLbl: label 'Member No:';
        EmptyStringCaptionLbl: label '..........................................................';
        Signature_CaptionLbl: label 'Signature:';
        I_acknowledge_receipt_of_the_above_amountCaptionLbl: label 'I acknowledge receipt of the above amount';
        EmptyStringCaption_Control1000000048Lbl: label '..........................................................';
        I_D_No_CaptionLbl: label 'I/D No.';
        Available_Balance_CaptionLbl: label 'Available Balance:';
        Book_Balance_Caption_Control1102760006Lbl: label 'Book Balance:';
        EmptyStringCaption_Control1102756001Lbl: label '..........................................................';
        Name_CaptionLbl: label 'Name:';
        Withdrawn_By_______________________________________CaptionLbl: label 'Withdrawn By :.....................................';
        You_were_served_by__CaptionLbl: label 'You were served by :';
        THANK_YOUCaptionLbl: label 'THANK YOU';
        Better_life_for_our_members_globallyCaptionLbl: label 'Better life for our members globally';
        CompanyInfo: Record "Company Information";
        CheckReport: Report Check;
        SumTransactionCharges: Decimal;
        ChAmount: Decimal;
        AvailableBalance: Decimal;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        Savings: Record "Savings Accounts";
        StaffNo: Code[20];
        ProductName: Text[50];
        AmountInWords: array [2] of Text;
        NumberText: array [2] of Text[80];
        user: Record User;
        CashierName: Text;
        Charges: Decimal;
        Duplicate: Text;
        GD2: Code[20];
        GD2Name: Text;
        DimensionValue: Record "Dimension Value";
        Narration: Text[100];
        GLAcc: Record "G/L Entry";
        Tax: Decimal;
        Amt: Decimal;
        Str: Code[30];
        Position: Integer;
        Length: Integer;
        NewStr: Text;
        NewStrAcName: Text;
}
