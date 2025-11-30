#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532249 pageextension70000121 extends "Data Exch. Setup Subform" 
{
    layout
    {

        //Unsupported feature: Code Modification on "SourceField(Control 5).OnAssistEdit".

        //trigger OnAssistEdit()
        //>>>> ORIGINAL CODE:
        //begin
            /*
            SourceAssistEdit(TempXMLBuffer);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            SourceAssistEdit(TempXMLStructure);
            */
        //end;
    }

    var
        TempXMLStructure: Record "XML Buffer" temporary;


    //Unsupported feature: Code Modification on "SetXMLDefinition(PROCEDURE 3)".

    //procedure SetXMLDefinition();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TempXMLBuffer.RESET;
        TempXMLBuffer.DELETEALL;

        IF XMLBuffer.FINDSET THEN
          REPEAT
            TempXMLBuffer.COPY(XMLBuffer);
            TempXMLBuffer.INSERT;
          UNTIL XMLBuffer.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        TempXMLStructure.RESET;
        TempXMLStructure.DELETEALL;

        IF XMLStructure.FINDSET THEN
          REPEAT
            TempXMLStructure.COPY(XMLStructure);
            TempXMLStructure.INSERT;
          UNTIL XMLStructure.NEXT = 0;
        */
    //end;

    //Unsupported feature: Property Modification (Name) on "SetXMLDefinition(PROCEDURE 3).XMLBuffer(Parameter 1000)".

}
