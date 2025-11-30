#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532126 pageextension70000036 extends "Accounting Periods"
{
    actions
    {
        addafter("C&lose Year")
        {
            action("Unlock Date")
            {
                ApplicationArea = All;
                Image = Undo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    StartYear: Date;
                    EndYear: Date;
                    AccountingPeriod: Record "Accounting Period";
                begin
                    StartYear := CalcDate('-CY-1Y', Today);
                    EndYear := CalcDate('+CY', StartYear);

                    AccountingPeriod.Reset;
                    AccountingPeriod.SetFilter("Starting Date", '%1..%2', StartYear, EndYear);
                    AccountingPeriod.SetRange("Date Locked", true);
                    if AccountingPeriod.FindSet then begin
                        repeat
                            AccountingPeriod."Date Locked" := false;
                            AccountingPeriod.Modify;
                        until AccountingPeriod.Next = 0;
                    end;
                end;
            }
        }
    }
}
