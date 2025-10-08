pageextension 58139 WhseReceiptSubform extends "Whse. Receipt Subform"
{
    layout
    {
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
            //1300 ++
            // field(ExternalDocNoRRCGCI; Rec.ExternalDocNoRRCGCI)
            // {
            //     ApplicationArea = All;
            // }
            //1300 --
        }
        addlast(Control1)
        {
            //404 Nachverfolgung von Buchungen im System
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System
        }
    }

    actions
    {
        // Add changes to page actions here
    }

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}