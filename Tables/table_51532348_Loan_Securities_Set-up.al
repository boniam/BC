#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532348 "Loan Securities Set-up"
{
    DrillDownPageID = "Loan Securities Set-Up";
    LookupPageID = "Loan Securities Set-Up";

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;

            trigger OnValidate()
            begin
                /*IF LoanApplications.GET(Code) THEN
                Category:=LoanApplications."Loan Product Type";    */

            end;
        }
        field(2;Type;Option)
        {
            NotBlank = true;
            OptionCaption = ' ,Real Estate,Plant and Equipment,Natural Reserves,Marketable Securities,Inventory,Motor Vehicle';
            OptionMembers = " ","Real Estate","Plant and Equipment","Natural Reserves","Marketable Securities",Inventory,"Motor Vehicle";
        }
        field(3;"Security Description";Text[50])
        {
        }
        field(5;Category;Option)
        {
            OptionCaption = ' ,Cash,Government Securities,Corporate Bonds,Equity,Mortgage Securities,Lien,Motor Vehicle,Others';
            OptionMembers = " ",Cash,"Government Securities","Corporate Bonds",Equity,"Mortgage Securities",Lien,"Motor Vehicle",Others;
        }
        field(6;"Collateral Multiplier";Decimal)
        {

            trigger OnValidate()
            begin
                //"Guarantee Value":="Collateral Multiplier"*0.7;
            end;
        }
        field(7;Examples;Text[250])
        {
        }
        field(8;Blocked;Boolean)
        {
        }
        field(9;"Last Date Modified";Date)
        {
            Editable = false;
        }
        field(10;"Revaluation Frequency";DateFormula)
        {
        }
        field(11;"FSV Multiplier %";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Code","Security Description")
        {
        }
    }

    trigger OnModify()
    begin
        "Last Date Modified":=Today;
    end;

    var
        LoanApplications: Record EDMS;
}
