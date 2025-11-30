#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532099 tableextension70000069 extends "Misc. Article Information" 
{
    fields
    {
        modify("Employee No.")
        {
            TableRelation = "HR Employees"."No.";
        }
    }
}
