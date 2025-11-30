#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532284 "Tiered Charges Lines"
{
    DrillDownPageID = "Tiered Charges Lines";
    LookupPageID = "Tiered Charges Lines";

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;"Lower Limit";Decimal)
        {

            trigger OnValidate()
            begin
                if "Lower Limit"<0 then
                Error('Lower Limit cannot be less than Zero');

                if "Upper Limit"<>0 then begin
                  if "Lower Limit">"Upper Limit" then
                    Error('Lower limit cannot be greater than the upper limit');
                end;
            end;
        }
        field(3;"Upper Limit";Decimal)
        {

            trigger OnValidate()
            begin
                if "Upper Limit"<0 then
                Error('Upper Limit cannot be less than Zero');
                if "Lower Limit"<>0 then begin
                  if "Upper Limit"<"Lower Limit" then
                    Error('Upper limit cannot be less than the lower limit amount');
                end;
            end;
        }
        field(4;"Charge Amount";Decimal)
        {
        }
        field(5;"Use Percentage";Boolean)
        {
        }
        field(6;Percentage;Decimal)
        {
        }
        field(7;"Additional Sacco Charges";Decimal)
        {
        }
        field(8;"Coretec Charge";Decimal)
        {
        }
        field(9;"Mrgm Empty Bags";Decimal)
        {
        }
        field(10;"Charge Amount2";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Code","Lower Limit")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
