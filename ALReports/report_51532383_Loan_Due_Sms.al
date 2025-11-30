#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532383 "Loan Due Sms"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Due Sms.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            DataItemTableView = where("Outstanding Balance"=filter(>0));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Loans.CalcFields("Outstanding Balance","Outstanding Interest","Outstanding Bills");
                if (Loans."Outstanding Balance"+Loans."Outstanding Interest") <= 0 then CurrReport.Skip;
                if (Loans."Outstanding Bills") <= 0 then CurrReport.Skip;
                if Loans."Repayment Start Date"=0D then Loans."Repayment Start Date":=CalcDate('1M',Loans."Application Date");
                Loans.Modify;
                if Loans.Interest=0 then if ProductFac.Get(Loans."Loan Product Type") then Loans.Interest:=ProductFac."Interest Rate (Max.)";
                Loans.Modify;
                if Loans."Repayment Start Date"<>0D then begin
                refdate:=CalcDate('1M',Loans."Repayment Start Date");
                 // MESSAGE('DATE %1',refdate);
                  end else refdate:=20010101D;
                //Sendsmsdate:=CALCDATE('-3D',refdate);
                RepSched.Reset;
                RepSched.SetRange(RepSched."Loan No.",Loans."Loan No.");
                if not RepSched.Find('-') then begin
                  LoansProcess.GenerateSchedule(Loans."Loan No.");
                  end;
                RepSched.Reset;
                RepSched.SetRange(RepSched."Loan No.",Loans."Loan No.");
                RepSched.SetRange(RepSched."Repayment Date",Today);
                if RepSched.Find('-') then begin
                  RepSched.CalcSums("Principal Repayment","Monthly Repayment");
                  Expectedppyment:=(RepSched."Principal Repayment") * (RepSched."Instalment No");
                  Expectedintpyment:= (Loans."Outstanding Interest");
                  Exptotalpyment:=Expectedintpyment + Expectedppyment;
                  Loanbal:= Loans."Outstanding Balance" + Loans."Outstanding Interest";
                  Arrears:=Abs((Loans."Approved Amount"+ Loans."Outstanding Interest") -(Exptotalpyment +Loanbal));
                 Sendsmsdate:=RepSched."Repayment Date";
                
                ProductFac.Get(Loans."Loan Product Type");
                if (ProductFac."Product ID"='L12') or (ProductFac."Product ID"='L14') or (ProductFac."Product ID"='L16')
                   or (ProductFac."Product ID"='L17') or (ProductFac."Product ID"='L18') or (ProductFac."Product ID"='L15') then begin
                if Sendsmsdate=Today then begin
                  if Members.Get(Loans."Member No.") then begin
                    //ERROR('STOP%1',Loans."Loan No.");
                    SendSms.SendSms(Sourcetype::"Loan Due",Members."Mobile Phone No",'Your loan repayment for loan '+' '+Loans."Loan No."+' '
                    +'was due on'+' '+Format(Loans."Repayment Start Date")+' '+'Amount '+' '+Format(ROUND(Arrears,0.01,'>'))+'Kindly pay your due Loan. Lainisha Sacco',
                    '',Loans."Loan No.",false);//Loans."Loan Account",FALSE);
                
                 /*IF Members.GET("Member No.") THEN BEGIN
                
                    SendSms.SendSms(SourceType::"Loan Due",Members."Mobile Phone No",'Your loan repayment for loan '+' '+"Loan No."+' '+'is due on'+' '+FORMAT(RepSched."Repayment Date")+' '+'Amount '+' '+FORMAT(ROUND(RepSched."Monthly Repayment",0.01,'>')),
                    Loans."Loan No.",Loans."Loan Account",FALSE);
                    {SendSms.SendSms(SourceType::"Loan Due",Members."Mobile Phone No",'Your loan repayment for loan '+' '+"Loan No."+'of repayment '+' '+FORMAT(ROUND(RepSched."Monthly Repayment",0.01,'>'))+' '+'is due on'+FORMAT(RepSched."Repayment Date"),
                    Loans."Loan No.",Loans."Loan Account",FALSE);}
                
                  END;*/
                  end;
                  end;
                  end;
                  end;

            end;

            trigger OnPreDataItem()
            begin
                Expectedppyment:=0;
                Expectedintpyment:=0;
                Exptotalpyment:=0;
                Loanbal:=0;
                Arrears:=0;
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
        Members: Record Members;
        SendSms: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,"Loan Due";
        RepSched: Record "Loan Repayment Schedule";
        refdate: Date;
        Sendsmsdate: Date;
        ProductFac: Record "Product Factory";
        Expectedppyment: Decimal;
        Expectedintpyment: Decimal;
        Exptotalpyment: Decimal;
        Loanbal: Decimal;
        Arrears: Decimal;
        LoansProcess: Codeunit "Loans Process";
}
