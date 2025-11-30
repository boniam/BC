#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532031 "MD GL39"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/MD GL39.rdlc';
    Permissions = TableData "G/L Entry" = rimd;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            //TODO  DataItemTableView = where("Posting Date"=filter(<08;
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*UserSetup.RESET;
                     UserSetup.SETRANGE("User ID","G/L Entry"."User ID");
                     IF UserSetup.FIND('-') THEN BEGIN
                       "G/L Entry"."Global Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
                       "G/L Entry".MODIFY;
                       END;
                
                  AccountTransferHeader.RESET;
                  AccountTransferHeader.SETRANGE(No,FORMAT("G/L Entry"."Document No.",10));
                  IF AccountTransferHeader.FIND('-') THEN BEGIN
                    "G/L Entry"."Global Dimension 1 Code":=AccountTransferHeader."Global Dimension 1 Code";
                    "G/L Entry".MODIFY;
                    END;
                    ReceiptsHeader.RESET;
                    ReceiptsHeader.SETRANGE("No.","G/L Entry"."Document No.");
                    IF ReceiptsHeader.FIND('-') THEN BEGIN
                    "G/L Entry"."Global Dimension 1 Code":=ReceiptsHeader."Global Dimension 1 Code";
                    "G/L Entry".MODIFY;
                    END;
                   PaymentsHeader.RESET;
                   PaymentsHeader.SETRANGE("No.","G/L Entry"."Document No.");
                   IF PaymentsHeader.FIND('-') THEN BEGIN
                     "G/L Entry"."Global Dimension 1 Code":=PaymentsHeader."Global Dimension 1 Code";
                     "G/L Entry".MODIFY;
                     END;
                      DefaultDimension.RESET;
                DefaultDimension.SETRANGE("No.","G/L Entry"."Source No.");
                IF DefaultDimension.FIND('-') THEN BEGIN
                 // ERROR('stop');
                  "G/L Entry"."Global Dimension 1 Code":=DefaultDimension."Dimension Value Code";
                  "G/L Entry".MODIFY;
                  END;
                    */

                "G/L Entry"."Global Dimension 1 Code" := 'HQ';
                "G/L Entry".Modify;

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
        DefaultDimension: Record "Default Dimension";
        AccountTransferHeader: Record "Account Transfer Header";
        ReceiptsHeader: Record "Receipts Header";
        PaymentsHeader: Record "Payments Header";
        UserSetup: Record "User Setup";
}

