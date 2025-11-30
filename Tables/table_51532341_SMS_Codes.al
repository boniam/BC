#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532341 "SMS Codes"
{
    Caption = 'Dynamic Request Page Field';
    LookupPageID = "Dynamic Request Page Fields";

    fields
    {
        field(1;"Table ID";Integer)
        {
            Caption = 'Table ID';
            NotBlank = true;
            TableRelation = "Table Metadata".ID;

            trigger OnValidate()
            begin
                CalcFields("Table Name","Table Caption");
            end;
        }
        field(2;"Field ID";Integer)
        {
            Caption = 'Field ID';
            NotBlank = true;
            TableRelation = Field."No." where (TableNo=field("Table ID"));

            trigger OnValidate()
            begin
                CalcFields("Field Name","Field Caption");
            end;
        }
        field(3;"Table Name";Text[30])
        {
            CalcFormula = lookup("Table Metadata".Name where (ID=field("Table ID")));
            Caption = 'Table Name';
            FieldClass = FlowField;
        }
        field(4;"Table Caption";Text[30])
        {
            CalcFormula = lookup("Table Metadata".Caption where (ID=field("Table ID")));
            Caption = 'Table Caption';
            FieldClass = FlowField;
        }
        field(5;"Field Name";Text[30])
        {
            CalcFormula = lookup(Field.FieldName where (TableNo=field("Table ID"),
                                                        "No."=field("Field ID")));
            Caption = 'Field Name';
            FieldClass = FlowField;
        }
        field(6;"Field Caption";Text[30])
        {
            CalcFormula = lookup(Field."Field Caption" where (TableNo=field("Table ID"),
                                                              "No."=field("Field ID")));
            Caption = 'Field Caption';
            FieldClass = FlowField;
        }
        field(7;"Code";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Table ID","Field ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
