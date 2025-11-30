#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532316 "Investment Lines"
{

    fields
    {
        field(1;"Investment No";Code[20])
        {
        }
        field(2;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(3;Institution;Code[10])
        {
            TableRelation = Vendor where ("Vendor Type"=const(Institution));
        }
        field(4;"Institution Description";Text[100])
        {
        }
        field(5;"Investment Amount";Decimal)
        {

            trigger OnValidate()
            begin

                if Invheader.Get("Investment No") then begin

                  if "Investment Amount">Invheader."Available Amount" then
                    Error('The investment amount caanot be more than %1',Invheader."Available Amount");


                "Investment Amount (LCY)":="Investment Amount";
                "Total Amount (LCY)":="Investment Amount (LCY)";
                "Premium/Discount":="Investment Amount"-"Face Value";


                end;
            end;
        }
        field(6;"Sector Compliance";Boolean)
        {
        }
        field(7;"Share in Issue Compliance";Boolean)
        {
        }
        field(8;"Aggregate Compliance";Boolean)
        {
        }
        field(9;"Entity Compliance";Boolean)
        {
        }
        field(10;"Complinace Checked";Boolean)
        {
        }
        field(11;"Investment Amount (LCY)";Decimal)
        {
        }
        field(12;"Face Value";Decimal)
        {

            trigger OnValidate()
            begin
                if Invheader.Get("Investment No") then begin
                 if Invheader."Interest Mode"=Invheader."interest mode"::Arrears then
                   begin
                     if Invheader."Period Type"=Invheader."period type"::Days then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/365);
                     if Invheader."Period Type"=Invheader."period type"::Weeks then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/52);
                     if Invheader."Period Type"=Invheader."period type"::Months then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/12);
                     if Invheader."Period Type"=Invheader."period type"::Quaters then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/4);
                    "Investment Amount":="Face Value";
                    Validate("Investment Amount");
                 end else if Invheader."Interest Mode"=Invheader."interest mode"::Advance then begin
                     if Invheader."Period Type"=Invheader."period type"::Days then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/365);
                     if Invheader."Period Type"=Invheader."period type"::Weeks then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/52);
                     if Invheader."Period Type"=Invheader."period type"::Months then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/12);
                     if Invheader."Period Type"=Invheader."period type"::Quaters then
                    "Interest Amount":=(Invheader."Interest Rate"/100)*"Face Value"*(Invheader."Frequency Period"/4);

                  "Investment Amount":="Face Value"- "Interest Amount";
                  Validate("Investment Amount");
                  "Premium/Discount":="Investment Amount"-"Face Value";

                 end;
                 end;

                 if TarrifCodes.Get(Invheader."Withholding Tax Code") then begin
                    "Wht Tax Amount":=(TarrifCodes.Percentage/100)*"Interest Amount";
                    "Net Interest Amount":="Interest Amount"- "Wht Tax Amount"
                 end;

                  Validate("Investment Amount")
            end;
        }
        field(13;"Premium/Discount";Decimal)
        {
            Editable = false;
        }
        field(14;"Interest Amount";Decimal)
        {
            Editable = false;
        }
        field(15;"Net Interest Amount";Decimal)
        {
            Editable = false;
        }
        field(16;"Wht Tax Amount";Decimal)
        {
        }
        field(17;"Effective Exchange Rate";Decimal)
        {
        }
        field(18;"Total Amount (LCY)";Decimal)
        {
        }
        field(19;"Invested Amount";Decimal)
        {
            FieldClass = Normal;
        }
        field(20;"Investment Amount (FCY)";Decimal)
        {
        }
        field(21;"Fund Compliance";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Investment No","Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        InstitutionRec: Record Vendor;
        NoseriesMgt: Codeunit NoSeriesManagement;
        Invheader: Record "Investment Header";
        TarrifCodes: Record "Tariff Code s";
}
