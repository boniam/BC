#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532065 tableextension70000035 extends "Post Code" 
{
    fields
    {
        modify(County)
        {

            //Unsupported feature: Property Modification (Data type) on "County(Field 5)".

            TableRelation = "Segment/County/Dividend/Signat".Code where (Type=const(County));
        }
    }

    //Unsupported feature: Property Modification (Data type) on "ValidateCity(PROCEDURE 5).County(Parameter 1006)".


    //Unsupported feature: Property Modification (Data type) on "ValidatePostCode(PROCEDURE 6).County(Parameter 1005)".

}
