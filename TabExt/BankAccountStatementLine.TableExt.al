#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532073 tableextension70000043 extends "Bank Account Statement Line"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Check No."(Field 14)".
        field(50007; "Posting Exch. Entry No."; Integer)
        {
            // DataType = INTEGER;
            // DataLength = 20;
        }
        field(50000; Reconciled; Boolean)
        {

            trigger OnValidate()
            begin
                //check if the type of entry that the user has selected is difference
                if Rec.Type = Rec.Type::Difference then begin
                    Error('Differences cannot be reconciled');
                end;
            end;
        }
        field(50001; "Notes Line 1"; Text[250])
        {
        }
        field(50002; "Notes Line 2"; Text[250])
        {
        }
        field(50003; "Notes Line 3"; Text[250])
        {
        }
        field(50004; "Notes Line 4"; Text[250])
        {
            Enabled = false;
        }
        field(50005; "Notes Line 5"; Text[250])
        {
        }
        field(50006; "Notes Line 6"; Text[250])
        {
        }
    }
}
