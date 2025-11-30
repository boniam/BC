#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532038 "Update Branch Based On Use"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Branch Based On Use.rdlc';
    Permissions = TableData "G/L Entry" = rimd;

    dataset
    {
        dataitem(GLEn; "G/L Entry")
        {
            //TODO  DataItemTableView = where("Posting Date"=filter(>=08;
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin

                if UserSetup.Get(GLEn."User ID") then begin
                    GLEn."Global Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
                    GLEn.Modify;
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

    var
        UserSetup: Record "User Setup";
}

