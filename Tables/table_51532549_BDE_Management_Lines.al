#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532549 "BDE Management Lines"
{

    fields
    {
        field(1;"Header No";Code[20])
        {
        }
        field(2;"Product Type";Code[10])
        {
            TableRelation = if (Type=filter(Credit|Savings)) "Product Factory"."Product ID"
                            else if (Type=filter(ATM)) "Product Factory"."Product ID" where ("Loan Disbursement Account"=filter(true));

            trigger OnValidate()
            begin
                if ProductFactory.Get("Product Type") then begin
                  "Pruduct Name":=ProductFactory."Product Description";
                  "Group Target":=ProductFactory.Target;
                end else begin
                  "Pruduct Name":='';
                  "Group Target":=0;
                  end;

                if BDEManagementHeader.Get("Header No") then begin
                  "BDE No.":=BDEManagementHeader."Employee No";
                  end;
            end;
        }
        field(3;"Pruduct Name";Text[50])
        {
            Editable = false;
        }
        field(4;"Individual Target";Decimal)
        {
        }
        field(5;"Group Target";Decimal)
        {
            Editable = false;
        }
        field(6;"No. Sold";Integer)
        {
            CalcFormula = count("BDE Management Buffer" where (Type=field(Type),
                                                               "BDE No."=field("BDE No."),
                                                               "Product Type"=field("Product Type")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(7;Disbursed;Decimal)
        {
            CalcFormula = sum("BDE Management Buffer".Amount where (Type=field(Type),
                                                                    "BDE No."=field("BDE No."),
                                                                    Transfered=filter(true),
                                                                    "Product Type"=field("Product Type")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(8;"Pending Sact";Decimal)
        {
            CalcFormula = sum("BDE Management Buffer".Amount where (Type=field(Type),
                                                                    "BDE No."=field("BDE No."),
                                                                    Transfered=filter(false),
                                                                    "Product Type"=field("Product Type")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(9;"BDE No.";Code[20])
        {
        }
        field(10;Type;Option)
        {
            OptionCaption = ' ,Credit,Savings,ATM';
            OptionMembers = " ",Credit,Savings,ATM;
        }
        field(11;"Account No";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Header No","Product Type",Type)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        ProductFactory: Record "Product Factory";
        BDEManagementHeader: Record "BDE Management Header";
}
