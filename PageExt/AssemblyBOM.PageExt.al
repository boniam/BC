#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532084 pageextension70000015 extends "Assembly BOM" 
{
    layout
    {
        modify("Resource Usage Type")
        {
            Editable = IsResource;
            HideValue = not IsResource;
        }

        //Unsupported feature: Code Modification on "Type(Control 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IsEmptyOrItem := Type IN [Type::" ",Type::Item];
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IsResource := Type = Type::Resource
            */
        //end;
    }

    var
        [InDataSet]
        IsResource: Boolean;


    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IsEmptyOrItem := Type IN [Type::" ",Type::Item];
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IsResource := Type = Type::Resource
        */
    //end;
}
