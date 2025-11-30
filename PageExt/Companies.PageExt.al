#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532200 pageextension70000073 extends Companies 
{
    var
        UserSetup: Record "User Setup";


    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
        /*
        UserSetup.RESET;
         UserSetup.SETRANGE(UserSetup."User ID",USERID);
         IF UserSetup.FIND('-') THEN
          BEGIN
           IF UserSetup."Companies Access"=FALSE THEN
             ERROR('You Have No Rights. Please Contact Your Systems Administrator')
            END;
        */
    //end;
}
