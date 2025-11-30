#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532242 "Checkoff Advice - Savings"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Checkoff Advice - Savings.rdlc';

    dataset
    {
        dataitem("Checkoff Advice Header";"Checkoff Advice Header")
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_2; 2)
            {
            }
            dataitem("Checkoff Advice Line";"Checkoff Advice Line")
            {
                DataItemLink = "Advice Header No."=field("No.");
                RequestFilterFields = "Employer Code";
                column(ReportForNavId_1; 1)
                {
                }
                column(MemberNo;"Checkoff Advice Line"."Member No.")
                {
                }
                column(PayrollNo;"Checkoff Advice Line"."Payroll No")
                {
                }
                column(Name;Name)
                {
                }
                column(AmountOn;"Checkoff Advice Line"."Amount On")
                {
                }
                column(AmountOff;"Checkoff Advice Line"."Amount Off")
                {
                }
                column(BalanceOn;"Checkoff Advice Line"."Balance On")
                {
                }
                column(BalaceOff;"Checkoff Advice Line"."Balance Off")
                {
                }
                column(ProductFactory;ProdName)
                {
                }
                column(CompanyName;Company.Name)
                {
                }
                column(CompanyAddress;Company.Address)
                {
                }
                column(ComapnyPicture;Company.Picture)
                {
                }
                column(Period;"Checkoff Advice Header".Period)
                {
                }
                column(EmployerName;"Checkoff Advice Header"."Employer Name")
                {
                }
                column(EmployerAccountNo;"Checkoff Advice Line"."Employer Account No.")
                {
                }
                column(Narration;"Checkoff Advice Line"."Advice Type")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Amount:=0;
                    if ProductFactory.Get("Checkoff Advice Line"."Product Type") then begin
                      if ProductFactory."Product Class Type"=ProductFactory."product class type"::Loan then
                      CurrReport.Skip;
                      ProdName:=ProductFactory."Product Description"
                      end;
                    if Members.Get("Checkoff Advice Line"."Member No.") then begin
                        CheckoffAdviceLine.Reset;
                        CheckoffAdviceLine.SetCurrentkey("Member No.");
                        CheckoffAdviceLine.SetRange("Advice Header No.","Checkoff Advice Header"."No.");
                        CheckoffAdviceLine.SetRange("Member No.",Members."No.");
                        if CheckoffAdviceLine.Find('-') then begin
                          repeat
                            MemberNo:=CheckoffAdviceLine."Member No.";
                            Name:=CheckoffAdviceLine.Names;
                            Amount:=Amount+CheckoffAdviceLine."Amount On"+CheckoffAdviceLine.Interest;
                            until CheckoffAdviceLine.Next=0;
                          end;
                    end;
                    //IF Turn=2 THEN CurrReport.SKIP
                end;

                trigger OnPreDataItem()
                begin
                    i:=1;
                end;
            }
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
        Company.Get;
        Company.CalcFields(Picture);
    end;

    var
        ProductFactory: Record "Product Factory";
        Loans: Record Loans;
        Members: Record Members;
        ClolumHeader: Code[10];
        ColumnValue: Decimal;
        MemberNo: Code[10];
        PayrollNo: Code[10];
        Name: Text;
        Interest: Decimal;
        Amount: Decimal;
        CheckoffAdviceLine: Record "Checkoff Advice Line";
        Turn: Integer;
        CulumnA: array [50] of Code[10];
        Company: Record "Company Information";
        i: Integer;
        ProdName: Text;
}
