#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532394 "SASRA Sectoral Classification"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/SASRA Sectoral Classification.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("SASRA Main Sector";"SASRA Main Sector")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(MainCode_SASRAMainSector;"SASRA Main Sector"."Main Code")
            {
            }
            column(Description_SASRAMainSector;"SASRA Main Sector".Description)
            {
            }
            dataitem("SASRA Sub Sector I";"SASRA Sub Sector I")
            {
                DataItemLink = "Main Code"=field("Main Code");
                column(ReportForNavId_4; 4)
                {
                }
                column(SubCode_SASRASubSectorI;"SASRA Sub Sector I"."Sub Code")
                {
                }
                column(Description_SASRASubSectorI;"SASRA Sub Sector I".Description)
                {
                }
                dataitem("SASRA Sub Sector II";"SASRA Sub Sector II")
                {
                    DataItemLink = "Main Code"=field("Main Code"),"Sub Code"=field("Sub Code");
                    column(ReportForNavId_7; 7)
                    {
                    }
                    column(PreCode_SASRASubSectorII;"SASRA Sub Sector II"."Pre Code")
                    {
                    }
                    column(Description_SASRASubSectorII;"SASRA Sub Sector II".Description)
                    {
                    }
                    column(Balance_Amount;Bal)
                    {
                    }
                    column(ApprovedAmt;ApprovedAmt)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        Bal:=0;
                        ApprovedAmt:=0;
                        Loans.Reset;
                        Loans.SetRange(Posted,true);
                        //Loans.SETFILTER("Disbursement Date",'%1..%2',MinFilterDate,MAxFilterDate);
                        Loans.SetFilter("Date Filter",'%1..%2',MinFilterDate,MAxFilterDate);
                        Loans.SetRange("SASRA Sub Sector II","SASRA Sub Sector II"."Pre Code");
                        if Loans.Find('-') then begin
                          //Loans.CALCFIELDS("Outstanding Balance");
                          repeat
                            Loans.CalcFields("Outstanding Balance");
                            Bal:=Bal+Loans."Outstanding Balance";
                          until Loans.Next = 0;
                        end;

                        Loans.Reset;
                        Loans.SetRange(Posted,true);
                        Loans.SetRange("Disbursement Date",MinFilterDate,MAxFilterDate);
                        Loans.SetRange("SASRA Sub Sector II","SASRA Sub Sector II"."Pre Code");
                        if Loans.Find('-') then begin
                          repeat
                            ApprovedAmt+=Loans."Approved Amount";
                          until Loans.Next = 0;
                        end;
                    end;
                }
            }

            trigger OnPreDataItem()
            begin
                MAxFilterDate:="SASRA Main Sector".GetRangemax("Date Filter");
                MinFilterDate:="SASRA Main Sector".GetRangeMin("Date Filter");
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
        Loans: Record Loans;
        Bal: Decimal;
        MAxFilterDate: Date;
        MinFilterDate: Date;
        ApprovedAmt: Decimal;
}
