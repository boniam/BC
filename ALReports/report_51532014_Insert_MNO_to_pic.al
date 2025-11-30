#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532014 "Insert MNO to pic"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Insert MNO to pic.rdlc';

    dataset
    {
        dataitem(Members;Members)
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //PicturesandSigntures.INIT;
                PicturesandSigntures."Member No":=Members."No.";
                PicturesandSigntures."Picture No":=Members."No.";
                PicturesandSigntures."Signature No":=Members."No.";
                PicturesandSigntures.Insert;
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
        PicturesandSigntures: Record "Pictures and Signtures";
}
