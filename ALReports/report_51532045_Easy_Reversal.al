#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532045 "Easy Reversal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Easy Reversal.rdlc';

    dataset
    {
        dataitem(Int; "Integer")
        {
            DataItemTableView = where(Number = const(1));
            MaxIteration = 1;
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GLEntry.Reset;
                GLEntry.SetFilter("Posting Date", '%1', PDate);
                //GLEntry.SETRANGE("Document No.",DocNo);
                GLEntry.SetRange("G/L Account No.", '400-000-418');
                GLEntry.SetRange(Description, 'MPESA Corporate Charges');
                GLEntry.SetRange(Reversed, false);
                GLEntry.SetFilter("Reversed Entry No.", '');
                GLEntry.SetFilter("Reversed by Entry No.", '');
                if GLEntry.Find('-') then
                    repeat
                    begin

                        Clear(ReversalEntry);
                        ReversalEntry.SetHideDialog(true);
                        //ReversalEntry.SETH;
                        if GLEntry.Reversed then
                            ReversalEntry.AlreadyReversedEntry(Int.TableCaption, GLEntry."Transaction No.");
                        if GLEntry."Journal Batch Name" = '' then
                            ReversalEntry.TestFieldError;
                        GLEntry.TestField("Transaction No.");
                        ReversalEntry.ReverseTransaction(GLEntry."Transaction No.");
                    end;
                    until GLEntry.Next = 0;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PDate; PDate)
                {
                    ApplicationArea = All;
                    Caption = 'Start Date';
                }
                field(DocNo; DocNo)
                {
                    ApplicationArea = All;
                    Caption = 'Doc No';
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
        PDate: Date;
        DocNo: Code[20];
        GLEntry: Record "G/L Entry";
        ReversalEntry: Record "Reversal Entry";
        EndDate: Date;
}
