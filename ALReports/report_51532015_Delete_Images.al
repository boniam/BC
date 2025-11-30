#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532015 "Delete Images"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Delete Images.rdlc';

    dataset
    {
        dataitem("Pictures and Signtures";"Pictures and Signtures")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Pictures and Signtures".CalcFields("Pictures and Signtures".Picture,"Pictures and Signtures".Signature);
                if "Pictures and Signtures".Picture.Hasvalue=true then
                  begin
                //ImageData.INIT;
                ImageData.Reset;
                ImageData.SetRange("Member No","Pictures and Signtures"."Member No");
                if ImageData.Find('-') then
                  begin
                //ImageData."Member No":="Pictures and Signtures"."Member No";
                ImageData.Signature:="Pictures and Signtures".Signature;
                ImageData.Picture:="Pictures and Signtures".Picture;
                ImageData.CalcFields(Picture);
                //IF ImageData.Picture.HASVALUE=FALSE THEN
                ImageData.Modify;
                end;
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
        ImageData: Record "Image Data";
}
