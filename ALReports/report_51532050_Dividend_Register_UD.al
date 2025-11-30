#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532050 "Dividend Register UD"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Dividend Register UD.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "No.",Status;
            column(ReportForNavId_11; 11)
            {
            }
            column(CompanyInformation_Name;CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture;CompanyInformation.Picture)
            {
            }
            column(CompanyAddress;CompanyAddress)
            {
            }
            column(CompanyTelephone;CompanyTelephone)
            {
            }
            column(CommunicationOnline;CommunicationOnline)
            {
            }
            column(No_Members;Members."No.")
            {
            }
            column(Name_Members;Members.Name)
            {
            }
            column(Shares_DividendProgression;Amount[1])
            {
            }
            column(QualifyingShares_DividendProgression;Amount[2])
            {
            }
            column(GrossDividends_DividendProgression;Amount[3])
            {
            }
            column(WitholdingTax_DividendProgression;Amount[4])
            {
            }
            column(NetDividends_DividendProgression;Amount[5])
            {
            }

            trigger OnAfterGetRecord()
            begin
                 SavingsAccounts.Reset;
                 SavingsAccounts.SetRange(SavingsAccounts."Member No.",Members."No.");
                 SavingsAccounts.SetFilter(SavingsAccounts."Loan Disbursement Account",'%1',true);
                 if SavingsAccounts.Find('+') then begin
                  // IF SavingsAccounts.Blocked<>SavingsAccounts.Blocked::" " THEN CurrReport.SKIP;
                 blockstatus:=SavingsAccounts.Blocked;
                 Members.Status:=SavingsAccounts.Status;
                 // SavingsAccountNo:=SavingsAccounts."No."; SavingsProductID:=SavingsAccounts."Product Type"; SavingsProductName:=SavingsAccounts."Product Name";
                 end;
                 DividendProgression.Reset;
                DividendProgression.SetRange(DividendProgression."Member No",Members."No.");
                if DividendProgression.Find('-') then begin
                 DividendProgression.CalcSums(DividendProgression.Shares,DividendProgression."Qualifying Shares",DividendProgression."Gross Dividends",
                                              DividendProgression."Witholding Tax",DividendProgression."Net Dividends");

                                              Amount[1]:= DividendProgression.Shares;
                                              Amount[2]:= DividendProgression."Qualifying Shares";
                                              Amount[3]:= DividendProgression."Gross Dividends";
                                              Amount[4]:= DividendProgression."Witholding Tax";
                                              Amount[5]:= DividendProgression."Net Dividends";
                end else
                CurrReport.Skip;
                if Amount[3]=0 then CurrReport.Skip;
                if (blockstatus<>Blockstatus::All) and (Members.Status<>Members.Status::Closed) then CurrReport.Skip;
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

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
          CompanyInformation.CalcFields(CompanyInformation.Picture);
          CompanyAddress:= CompanyInformation.Address+' -Post Code: '+CompanyInformation."Post Code"+' -City:'+CompanyInformation.City+' Region: '+ CompanyInformation."Country/Region Code";
          CompanyTelephone :='Tel: '+CompanyInformation."Phone No."+' -Office Tel: '+CompanyInformation."Phone No. 2";
          CommunicationOnline:='E-mail: '+CompanyInformation."E-Mail"+'- Website: '+CompanyInformation."Home Page";
    end;

    var
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        CompanyInformation: Record "Company Information";
        DividendProgression: Record "Dividend Progression";
        DividendSavings: Decimal;
        QualifyingSavings: Decimal;
        GrossDividend: Decimal;
        WTax: Decimal;
        NetDividend: Decimal;
        Amount: array [10] of Decimal;
        SavingsAccounts: Record "Savings Accounts";
        blockstatus: Option " ",Credit,Debit,All;
        status: Option " ",New,Active,Dormant,Frozen,"Withdrawal Application",Withdrawn,Deceased,Defaulter,Closed;
}
