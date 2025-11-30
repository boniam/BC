#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532056 pageextension70000001 extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Use Sales Agents"; rec."Use Sales Agents")
            {
                ApplicationArea = All;
            }
            field("Accrue Registration Fee"; rec."Accrue Registration Fee")
            {
                ApplicationArea = All;
            }
            field("Sacco Code"; rec."Sacco Code")
            {
                ApplicationArea = All;
            }
            field("ED Code"; rec."ED Code")
            {
                ApplicationArea = All;
            }
        }
    }
}
