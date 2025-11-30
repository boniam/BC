#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532407 "Delegates List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Delegates List.rdlc';

    dataset
    {
        dataitem("Delegate Groupss";"Delegate Groupss")
        {
            RequestFilterFields = "Global Dimension 1 Code","Code","Electoral Zone";
            column(ReportForNavId_10; 10)
            {
            }
            column(Snos;Sno)
            {
            }
            column(FORMAT_TODAY_0_4_;Format(Today,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PageNo)
            {
            }
            column(USERID;UserId)
            {
            }
            column(CompanyInfo__Address_2_;Company."Address 2")
            {
            }
            column(CompanyInfo_Address;Company.Address)
            {
            }
            column(Company_Name;Company.Name)
            {
            }
            column(Company_Picture;Company.Picture)
            {
            }
            column(Code_DelegateGroupss;"Delegate Groupss".Code)
            {
            }
            column(DelegateGroupDescription_DelegateGroupss;"Delegate Groupss"."Delegate Group Description")
            {
            }
            column(ElectoralZone_DelegateGroupss;"Delegate Groupss"."Electoral Zone")
            {
            }
            column(ElectoralZoneName_DelegateGroupss;"Delegate Groupss"."Electoral Zone Name")
            {
            }
            column(GlobalDimension1Code_DelegateGroupss;"Delegate Groupss"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_DelegateGroupss;"Delegate Groupss"."Global Dimension 2 Code")
            {
            }
            column(CreatedBy_DelegateGroupss;"Delegate Groupss"."Created By")
            {
            }
            column(CreationDate_DelegateGroupss;"Delegate Groupss"."Creation Date")
            {
            }
            column(NoSeries_DelegateGroupss;"Delegate Groupss"."No. Series")
            {
            }
            column(County_DelegateGroupss;"Delegate Groupss".County)
            {
            }
            column(SubCounty_DelegateGroupss;"Delegate Groupss"."Sub-County")
            {
            }
            column(CountyName_DelegateGroupss;"Delegate Groupss"."County Name")
            {
            }
            column(SubCountyName_DelegateGroupss;"Delegate Groupss"."Sub-County Name")
            {
            }
            column(Status_DelegateGroupss;"Delegate Groupss".Status)
            {
            }
            column(GlobalDimension1Name_DelegateGroupss;"Delegate Groupss"."Global Dimension 1 Name")
            {
            }
            column(GlobalDimension2Name_DelegateGroupss;"Delegate Groupss"."Global Dimension 2 Name")
            {
            }
            column(ProvinceCode_DelegateGroupss;"Delegate Groupss"."Province Code")
            {
            }
            column(ProvinceName_DelegateGroupss;"Delegate Groupss"."Province Name")
            {
            }
            dataitem("Delegate Memberss";"Delegate Memberss")
            {
                DataItemLink = Code=field(Code);
                column(ReportForNavId_1; 1)
                {
                }
                column(Sno;Sno)
                {
                }
                column(Code_DelegateMemberss;"Delegate Memberss".Code)
                {
                }
                column(DelegateMNO_DelegateMemberss;"Delegate Memberss"."Delegate MNO.")
                {
                }
                column(DelegateName_DelegateMemberss;"Delegate Memberss"."Delegate Name")
                {
                }
                column(Position_DelegateMemberss;"Delegate Memberss".Position)
                {
                }
                column(JobTittle_DelegateMemberss;"Delegate Memberss"."Job Tittle")
                {
                }
                column(Status_DelegateMemberss;"Delegate Memberss".Status)
                {
                }
                column(Retired_DelegateMemberss;Retited)
                {
                }
                column(RetireDate_DelegateMemberss;"Delegate Memberss"."Retire Date")
                {
                }
                column(ServicePeriod_DelegateMemberss;"Delegate Memberss"."Service Period")
                {
                }
                column(RetiredBy_DelegateMemberss;"Delegate Memberss"."Retired By")
                {
                }
                column(EntryNo_DelegateMemberss;"Delegate Memberss"."Entry No")
                {
                }
                column(Reasonforretirement_DelegateMemberss;"Delegate Memberss"."Reason for retirement")
                {
                }
                column(ElectoralZone_DelegateMemberss;"Delegate Memberss"."Electoral Zone")
                {
                }
                column(ElectoralZoneName_DelegateMemberss;"Delegate Memberss"."Electoral Zone Name")
                {
                }
                column(AppointmentDate_DelegateMemberss;"Delegate Memberss"."Appointment Date")
                {
                }
                column(ExpiryDate_DelegateMemberss;"Delegate Memberss"."Expiry Date")
                {
                }
                column(GlobalDimension1Code_DelegateMemberss;"Delegate Memberss"."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension1Name_DelegateMemberss;"Delegate Memberss"."Global Dimension 1 Name")
                {
                }
                column(IDNo_DelegateMemberss;"Delegate Memberss"."ID No.")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    if "Delegate Memberss".Retired=true then Retited:='Yes' else
                      Retited:='No';
                end;

                trigger OnPreDataItem()
                begin
                    if Company.Get() then
                    Company.CalcFields(Company.Picture);
                      GenSetUp.Get();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Sno+=1;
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
        Company: Record "Company Information";
        GenSetUp: Record "General Set-Up";
        Sno: Integer;
        Retited: Text;
}
