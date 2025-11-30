#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532116 "HR Appraisal Eval Areas"
{

    fields
    {
        field(1;"Assign To";Code[20])
        {
            TableRelation = "HR Jobs";

            trigger OnValidate()
            begin
                "Assigned To":=' ';
                Jobs.Reset;
                Jobs.SetRange(Jobs."Job ID","Assign To");
                if Jobs.Find('-') then
                "Assigned To":=Jobs."Job Description";
            end;
        }
        field(2;"Code";Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            var
                HRAppEvalAreas: Record "HR Appraisal Eval Areas";
            begin
                HRAppEvalAreas.Reset;
                HRAppEvalAreas.SetRange(HRAppEvalAreas.Code,Code);
                if HRAppEvalAreas.Find('-') then
                begin
                    Error('Code [%1] already exist, Please use another code',Code);
                end;
            end;
        }
        field(3;"Line No.";Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(4;"Categorize As";Option)
        {
            OptionCaption = ' ,Employee''s Subordinates,Employee''s Peers,External Sources,Job Specific,Self Evaluation';
            OptionMembers = " ","Employee's Subordinates","Employee's Peers","External Sources","Job Specific","Self Evaluation";
        }
        field(5;"Sub Category";Option)
        {
            OptionCaption = ' ,Objectives,Core Responsibilities / Duties,Attendance & Punctuality,Communication,Cooperation,Planning & Organization,Quality,Team Work,Sales Skills,Leadership,Performance Coaching';
            OptionMembers = " ",Objectives,"Core Responsibilities / Duties","Attendance & Punctuality",Communication,Cooperation,"Planning & Organization",Quality,"Team Work","Sales Skills",Leadership,"Performance Coaching";
        }
        field(6;Description;Text[250])
        {
            NotBlank = false;
        }
        field(7;"Include in Evaluation Form";Boolean)
        {
        }
        field(8;"External Source Type";Option)
        {
            OptionCaption = ' ,Vendor,Customer';
            OptionMembers = " ",Vendor,Customer;
        }
        field(9;"External Source Code";Code[10])
        {
            TableRelation = if ("External Source Type"=const(Customer)) Customer."No."
                            else if ("External Source Type"=const(Vendor)) Vendor."No.";
        }
        field(10;"External Source Name";Text[100])
        {
            FieldClass = Normal;
        }
        field(11;"Assigned To";Text[100])
        {
            Editable = false;
        }
        field(12;Blocked;Boolean)
        {
        }
        field(13;"Appraisal Period";Code[20])
        {
            TableRelation = "HR Lookup Values".Code where (Type=filter("Appraisal Period"),
                                                           Closed=const(false));
        }
        field(14;"Unit of Measure";Code[20])
        {
            TableRelation = "Human Resource Unit of Measure".Code;
        }
    }

    keys
    {
        key(Key1;"Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Jobs: Record "HR Jobs";
}
