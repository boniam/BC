#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532263 "M-SACCO Paybill Keywords"
{

    fields
    {
        field(1;Keyword;Text[50])
        {
            NotBlank = true;
        }
        field(2;"Loan Code";Code[20])
        {
            TableRelation = "Product Factory"."Product ID";

            trigger OnValidate()
            begin
                GenerateKeyword
            end;
        }
        field(3;"Destination Type";Option)
        {
            OptionMembers = "None","Loan Repayment","Shares Capital","Deposit Contribution","Benevolent Funds";
        }
        field(4;Account;Code[20])
        {
            TableRelation = "Savings Accounts"."No.";

            trigger OnValidate()
            begin
                MSACCOPaybillKeywords1.Reset;
                MSACCOPaybillKeywords1.SetRange(MSACCOPaybillKeywords1.Account,Account);
                if MSACCOPaybillKeywords1.Find('-') then Error('Account Has Been issued With Short Code');

                GenerateKeyword
            end;
        }
        field(21;"No. Series";Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(22;"Line No";Code[10])
        {
        }
        field(23;"Mobile Phone No.";Code[15])
        {

            trigger OnValidate()
            begin
                //Sendsms.SendSms(Source::"Account Status","Mobile Phone No.",'Your short code is',co,saccoAccount."No.",FALSE);
            end;
        }
        field(40;"Recruited By12";Code[20])
        {
            Enabled = false;
            TableRelation = "HR Employees"."No.";
        }
        field(41;"Recruited By Name12";Text[50])
        {
            Enabled = false;
        }
        field(50090;"Recruited by Name";Code[40])
        {
            Editable = false;
            TableRelation = "HR Employees"."Full Name";
        }
        field(50091;"Recruited By Type";Option)
        {
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(50092;"Recruited By";Code[20])
        {
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            begin
                // IF CustMembr.GET("Reactivated By") THEN
                //  "Reactivated by Name":=CustMembr.Name;
                if HREmployees.Get("Recruited By") then
                  "Recruited by Name":=HREmployees."Full Name";
                //now
            end;
        }
    }

    keys
    {
        key(Key1;Keyword,"Line No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
         if "Line No" = '' then begin
          NoSetup.Get;
          NoSetup.TestField(NoSetup."Msacco Keyword Code");
          NoSeriesMgt.InitSeries(NoSetup."Msacco Keyword Code",xRec."No. Series",0D,"Line No","No. Series");
          end;
    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        MSACCOPaybillKeywords1: Record "M-SACCO Paybill Keywords";
        SendSms: Codeunit SendSms;
        Source: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
        HREmployees: Record "HR Employees";

    local procedure GenerateKeyword()
    begin
        Keyword:= "Line No";
    end;
}
