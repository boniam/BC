#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532214 "Fixed Deposit Notification Lis"
{

    fields
    {
        field(1;"User Type";Option)
        {
            OptionCaption = 'User,Member';
            OptionMembers = User,Member;
        }
        field(2;"User Id";Code[50])
        {
            TableRelation = if ("User Type"=const(User)) "User Setup";
        }
        field(3;"Fixed Deposit Type";Code[20])
        {
        }
        field(4;"Notification Type";Option)
        {
            Description = 'Blank,Email,Notification,SMS';
            OptionCaption = ' ,Email,SMS';
            OptionMembers = " ",Email,Notification,SMS;
        }
        field(5;"Notification Period";Integer)
        {
            Caption = 'Notification Period(Days)';
            Description = 'How many days before maturing';
        }
    }

    keys
    {
        key(Key1;"Fixed Deposit Type","User Type","User Id")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
