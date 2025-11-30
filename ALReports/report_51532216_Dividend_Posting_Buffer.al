#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532216 "Dividend Posting Buffer"
{
    ProcessingOnly = true;

    dataset
    {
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
    var
        DividendProcess: Codeunit "Dividend Process";
        Members: Record Members;
    begin
        DividendProcess.GenerateDividendPostingEntries(Members."No.");

        Message(Text001);
    end;

    var
        Text001: label 'Successfully Processed.';
}
