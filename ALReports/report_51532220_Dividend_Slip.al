#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532220 "Dividend Slip"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Dividend Slip.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(DividendProgression;"Dividend Progression")
        {
            RequestFilterFields = "Member No","Start Date","End Date";
            column(ReportForNavId_1; 1)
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
            column(StartDate_DividendProgression;CalcDate('1Y',DividendProgression."End Date"))
            {
            }
            column(ProductType_DividendProgression;DividendProgression."Product Type")
            {
            }
            column(ProductName_DividendProgression;DividendProgression."Product Name")
            {
            }
            column(QualifyingShares_DividendProgression;DividendProgression."Qualifying Shares")
            {
            }
            column(Shares_DividendProgression;DividendProgression.Shares)
            {
            }
            column(GrossDividends_DividendProgression;DividendProgression."Gross Dividends")
            {
            }
            column(WitholdingTax_DividendProgression;DividendProgression."Witholding Tax")
            {
            }
            column(NetDividends_DividendProgression;DividendProgression."Net Dividends")
            {
            }
            column(No_Members;DividendProgression."Member No")
            {
            }
            column(ElectrolZone;ElectrolZone)
            {
            }
            column(Maddress;Maddress)
            {
            }
            column(Mcity;Mcity)
            {
            }
            column(Mname;MName)
            {
            }
            column(MPayrollNo;MPayrollNo)
            {
            }
            column(MNo;MNo)
            {
            }
            column(DivRate;DivRate)
            {
            }
            column(IntRate;IntRate)
            {
            }
            column(WthTax;WthTax)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Members.Reset;
                Members.SetRange("No.",DividendProgression."Member No");
                if Members.Find('-') then begin
                  ElectrolZone:=Members."Electrol Zone";
                  //Department:=
                  Maddress:=Members."Post Code";
                  Mcity:=Members.City;
                  MName:=Members.Name;
                  MNo:=Members."No.";
                  MPayrollNo:=Members."Payroll/Staff No./Farm No.";
                  end;

                if ProductFactory.Get(DividendProgression."Product Type") then begin
                  if ProductFactory."Interest Rate (Min.)"<>0 then
                  DivRate:=ProductFactory."Interest Rate (Min.)";
                 //  IF ProductFactory."Interest Rate (Max.)"<>0 THEN
                //  IntRate:=ProductFactory."Interest Rate (Min.)";
                    if ProductFactory."WithHolding Tax"<>0 then
                  WthTax:=ProductFactory."WithHolding Tax";
                end;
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
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        MNo: Code[50];
        MName: Text;
        MPayrollNo: Code[50];
        MIDNumber: Code[50];
        MEmployer: Code[50];
        Members: Record Members;
        ElectrolZone: Text;
        Department: Code[50];
        Section: Code[50];
        Maddress: Text[50];
        Mcity: Text[50];
        ProductFactory: Record "Product Factory";
        DivRate: Decimal;
        IntRate: Decimal;
        WthTax: Decimal;
}
