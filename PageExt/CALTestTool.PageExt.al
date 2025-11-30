#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532400 pageextension70000272 extends "CAL Test Tool" 
{
    actions
    {

        //Unsupported feature: Code Modification on "ExportProject(Action 17).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CALTestProjectMgt.Export(CurrentSuiteName);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CALTestProjectMgt.Export;
            */
        //end;
    }
}
