#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532012 "Fixed Asset  Register"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Fixed Asset  Register.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members;"Fixed Asset")
        {
            RequestFilterFields = "No.";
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
            column(No_Members;Members."No.")
            {
            }
            column(Name_Members;Members.Description)
            {
            }
            column(GlobalDimension1Code_Members;Members."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Members;Members."Global Dimension 2 Code")
            {
            }
            column(AcquisitionCost;AcquisitionCost)
            {
            }
            column(AccumulatedDepr;AccumulatedDepr)
            {
            }
            column(NetBV;NetBV)
            {
            }
            column(SNo;SNo)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SNo+=1;
                AcquisitionCost:=0;
                NetBV:=0;
                AccumulatedDepr:=0;
                FADepreciationBook.Reset;
                FADepreciationBook.SetRange("FA No.",Members."No.");
                //FADepreciationBook.SETFILTER(FADepreciationBook."FA Posting Date Filter",Members."FA Posting Date Filter");
                if FADepreciationBook.Find('-') then begin
                  FADepreciationBook.CalcFields("Acquisition Cost","Book Value",Depreciation);
                  AcquisitionCost:=FADepreciationBook."Acquisition Cost";
                  AccumulatedDepr:=FADepreciationBook.Depreciation;
                  NetBV:=FADepreciationBook."Book Value";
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
        SNo: Integer;
        AcquisitionCost: Decimal;
        AccumulatedDepr: Decimal;
        NetBV: Decimal;
        FADepreciationBook: Record "FA Depreciation Book";
}
