#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532062 "HR E-Mail Parameters"
{

    fields
    {
        field(1;"Associate With";Option)
        {
            Caption = 'Associate With';
            OptionCaption = ' ,Vacancy Advertisements,Interview Invitations,General,HR Jobs,Regret Notification,Reliever Notifications,Leave Notifications,Activity Notifications,Send Payslip Email,Induction Schedule';
            OptionMembers = " ","Vacancy Advertisements","Interview Invitations",General,"HR Jobs","Regret Notification","Reliever Notifications","Leave Notifications","Activity Notifications","Send Payslip Email","Induction Schedule";
        }
        field(2;"Sender Name";Text[30])
        {
        }
        field(3;"Sender Address";Text[30])
        {
        }
        field(4;Recipients;Text[30])
        {
        }
        field(5;Subject;Text[100])
        {
        }
        field(6;Body;Text[250])
        {
        }
        field(7;"Body 2";Text[250])
        {
        }
        field(8;HTMLFormatted;Boolean)
        {
        }
        field(9;"Body 3";Text[250])
        {
        }
        field(10;"Body 4";Text[250])
        {
        }
        field(11;"Body 5";Text[250])
        {
        }
        field(12;"Template Path";Text[100])
        {
        }
        field(13;"Payslip Message";Text[100])
        {
        }
        field(14;Active;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Associate With")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
