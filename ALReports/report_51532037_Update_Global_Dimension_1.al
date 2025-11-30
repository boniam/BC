#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532037 "Update Global  Dimension 1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Global  Dimension 1.rdlc';
    Permissions = TableData "G/L Entry"=rimd;

    dataset
    {
        dataitem("G/L Entry";"G/L Entry")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //"G/L Entry"."Global Dimension 1 Code":= 'HQ';
                //"G/L Entry".MODIFY;
                
                GLEntry1.Reset;
                GLEntry1.SetRange("Entry No.","G/L Entry"."Entry No.");
                //GLEntry1.SETFILTER("Global Dimension 1 Code",'%1','');
                //GLEntry1.SETFILTER("Source No.",'TELL0014|TELL0016|TELL0007|TELL0018|TELL0012|BIMP0016');
                GLEntry1.Find('-');
                
                
                repeat if BankAccount.Get(GLEntry1."Source No.") then begin GLEntry1."Global Dimension 1 Code":=BankAccount."Global Dimension 1 Code"; end;
                  //IF BankAccount."Global Dimension 1 Code"='' THEN BEGIN GLEntry1."Global Dimension 1 Code":='HQ';  END;
                 //IF (GLEntry1."Source No."='BNK0001') OR (GLEntry1."Source No."='BNK0002') OR (GLEntry1."Source No."='BNK0003')
                  /*OR (GLEntry1."Source No."='TELL0018') OR (GLEntry1."Source No."='TELL0012') OR (GLEntry1."Source No."='BIMP0016')*/ //THEN //BIMP0016
                 // BEGIN
                 if GLEntry1."Source No."='' then begin GLEntry1."Global Dimension 1 Code":='HQ';  end;
                 if GLEntry1."Source No."='BIMP0013' then begin GLEntry1."Global Dimension 1 Code":='HQ';  end;
                 if GLEntry1."Source No."='BIMP0016' then begin GLEntry1."Global Dimension 1 Code":='CIAGIINI'; end;
                  //ERROR('DONE');
                  //IF GLEntry1."Global Dimension 1 Code"='HQ' THEN BEGIN//CIAGIINI BIMP0013
                   // GLEntry1."Global Dimension 1 Code":='';
                  // MESSAGE('done%1',GLEntry1."Global Dimension 1 Code");
                  if GLEntry1."Global Dimension 1 Code"='' then begin GLEntry1."Global Dimension 1 Code":='HQ';  end;
                   //ERROR('done');
                    GLEntry1.Modify;
                   // END ELSE GLEntry1."Global Dimension 1 Code":='CIAGIINI';
                    //END;
                    until GLEntry1.Next=0;
                    //END;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        GLEntry1: Record "G/L Entry";
        BankAccount: Record "Bank Account";
}
