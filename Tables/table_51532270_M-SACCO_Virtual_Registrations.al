#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532270 "M-SACCO Virtual Registrations"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Telephone No";Text[30])
        {
        }
        field(3;"Id No";Text[30])
        {
        }
        field(4;"Mpesa Names";Text[100])
        {
        }
        field(5;"IPRS Names";Text[100])
        {
        }
        field(6;"Date of Birth";Date)
        {
        }
        field(7;Occupation;Text[50])
        {
        }
        field(8;Citizenship;Text[30])
        {
        }
        field(9;Gender;Text[30])
        {
        }
        field(10;"Place Birth";Text[150])
        {
        }
        field(11;"Reg Office";Text[150])
        {
        }
        field(12;Posted;Boolean)
        {
        }
        field(13;IDisValid;Boolean)
        {
        }
        field(14;"Postal Address";Text[250])
        {
        }
        field(15;MyImage;Blob)
        {
            SubType = Bitmap;

            trigger OnLookup()
            begin
                //S
            end;
        }
        field(16;"Date of Birth2";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
