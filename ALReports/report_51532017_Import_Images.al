#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532017 "Import Images"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Import Images.rdlc';

    dataset
    {
        dataitem("Image Data"; "Image Data")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //CLEAR("Image Data".Picture);
                //CLEAR("Image Data".Signature);
                ClientFileNametext := 'E:\Photos';
                //TODO ServerFileNameText := FileMgt.UploadFileSilent(ClientFileNametext);
                //  FileMgt.BLOBImportFromServerFile(TempBlob, ServerFileNameText);
                ImageData.Init;
                ImageData."Member No" := ImageData."Member No";
                //TODO ImageData.Picture := TempBlob.Blob;
                ImageData.Insert;
                /*
                //TODO if Exists ('E:\Photos'+"Image Data"."Member No"+'.JPEG')
                 THEN BEGIN
                  "Image Data".Picture.IMPORT('E:\Photos'+"Image Data"."Member No"+'.JPEG',FALSE);
                  "Image Data".INSERT;
                END;
                */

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
        FileMgt: Codeunit "File Management";
        // TempBlob: Record TempBlob;
        ServerFileNameText: Text;
        ClientFileNametext: Text;
        ImageData: Record "Image Data";
}
