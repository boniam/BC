#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532229 "Generate Dormant Accounts"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(SavingsAccounts; "Savings Accounts")
        {
            DataItemTableView = where(Status = filter(Active | New));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                MemberMgt: Codeunit "Registration Process";
            begin
                MemberMgt.DormancyP(DateFilter, SavingsAccounts);
                //Status:=Status::Active; Blocked:=Blocked::" " ; MODIFY;
            end;

            trigger OnPostDataItem()
            var
                SuccessfulTxt: label 'Successfully Processed.';
            begin
                Message(SuccessfulTxt);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Date Filter:"; DateFilter)
                {
                    ApplicationArea = All;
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

    var
        DateFilter: Date;
}
