#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532047 tableextension70000017 extends "Company Information" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 31)".


        //Unsupported feature: Property Modification (Data type) on ""Ship-to County"(Field 33)".

        field(50000;"Company TIN";Code[20])
        {
        }
        field(50001;"Company Watermark";Blob)
        {
            SubType = Bitmap;
        }
        field(50002;"PIN No";Code[20])
        {
        }
        field(50003;Mission;Text[250])
        {
        }
        field(50004;"Receipt Statement";Text[250])
        {
        }
        field(50005;"Use Sales Agents";Boolean)
        {
        }
        field(50006;"Accrue Registration Fee";Boolean)
        {
        }
        field(50007;"Sacco Code";Code[10])
        {
        }
        field(50008;"ED Code";Code[10])
        {
        }
    }


    //Unsupported feature: Code Modification on "GetRegistrationNumber(PROCEDURE 14)".

    //procedure GetRegistrationNumber();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        EXIT("Registration No.");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        EXIT("VAT Registration No.");
        */
    //end;


    //Unsupported feature: Code Modification on "GetRegistrationNumberLbl(PROCEDURE 15)".

    //procedure GetRegistrationNumberLbl();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        EXIT(FIELDCAPTION("Registration No."));
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        EXIT(FIELDCAPTION("VAT Registration No."));
        */
    //end;
}
