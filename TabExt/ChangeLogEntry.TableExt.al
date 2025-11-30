#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532085 tableextension70000055 extends "Change Log Entry" 
{
    fields
    {
        modify("Table No.")
        {
            TableRelation = AllObj."Object ID" where ("Object Type"=const(Table));
        }

        //Unsupported feature: Property Modification (Data type) on ""Primary Key Field 1 Value"(Field 15)".


        //Unsupported feature: Property Modification (Data type) on ""Primary Key Field 2 Value"(Field 18)".


        //Unsupported feature: Property Modification (Data type) on ""Primary Key Field 3 Value"(Field 21)".

    }

    //Unsupported feature: Code Insertion on "OnDelete".

    //trigger OnDelete()
    //begin
        /*
        ERROR('You are not allowed to Delete entries!!');
        */
    //end;


    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
        /*
        ERROR('You are not allowed to modify entries!');
        */
    //end;


    //Unsupported feature: Code Modification on "GetLocalValue(PROCEDURE 5)".

    //procedure GetLocalValue();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        // The culture neutral storage format was added simultaneously with the Record ID field
        HasCultureNeutralValues := FORMAT("Record ID") <> '';
        Object.SETRANGE(Type,Object.Type::Table);
        Object.SETRANGE(ID,"Table No.");

        IF NOT Object.ISEMPTY AND (Value <> '') AND HasCultureNeutralValues THEN BEGIN
          RecordRef.OPEN("Table No.");
          IF RecordRef.FIELDEXIST("Field No.") THEN BEGIN
            FieldRef := RecordRef.FIELD("Field No.");
            IF ChangeLogManagement.EvaluateTextToFieldRef(Value,FieldRef) THEN
              EXIT(FORMAT(FieldRef.VALUE,0,1));
          END;
        END;

        EXIT(Value);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        // The culture neutral storage format was added simultaneously with the Record ID field
        HasCultureNeutralValues := FORMAT("Record ID") <> '';

        IF (Value <> '') AND HasCultureNeutralValues THEN BEGIN
          RecordRef.OPEN("Table No.");
          FieldRef := RecordRef.FIELD("Field No.");
          IF ChangeLogManagement.EvaluateTextToFieldRef(Value,FieldRef) THEN
            EXIT(FORMAT(FieldRef.VALUE,0,1));
        #13..15
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "GetLocalValue(PROCEDURE 5).Object(Variable 1005)".

}
