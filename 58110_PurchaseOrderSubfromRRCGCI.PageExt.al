pageextension 58110 PurchaseOrderSubfromRRCGCI extends "Purchase Order Subform"
{
    layout
    {
        //198 Show "Dimensions in cm" after description
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
            }
        }
        //198 Show "Dimensions in cm" after description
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
            field(VendorShipmentNoRRCGCI; rec.VendorShipmentNoRRCGCI)
            {
                ApplicationArea = all;
                Visible = false;
            }//594 commit
            field(VendorInvoiceNoRRCGCI; rec.VendorInvoiceNoRRCGCI)
            {
                ApplicationArea = all;
                Visible = false;
            }//594 commit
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