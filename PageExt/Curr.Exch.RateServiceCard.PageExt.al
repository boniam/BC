#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532269 pageextension70000141 extends "Curr. Exch. Rate Service Card" 
{
    var
        TempXMLStructure: Record "XML Buffer" temporary;


    //Unsupported feature: Code Modification on "GenerateXMLStructure(PROCEDURE 1)".

    //procedure GenerateXMLStructure();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TempXMLBuffer.RESET;
        TempXMLBuffer.DELETEALL;
        GetXMLStructure(TempXMLBuffer,WebServiceURL);
        TempXMLBuffer.RESET;
        CurrPage.SimpleDataExchSetup.PAGE.SetXMLDefinition(TempXMLBuffer);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        TempXMLStructure.RESET;
        TempXMLStructure.DELETEALL;
        GetXMLStructure(TempXMLStructure,WebServiceURL);
        TempXMLStructure.RESET;
        CurrPage.SimpleDataExchSetup.PAGE.SetXMLDefinition(TempXMLStructure);
        */
    //end;
}
