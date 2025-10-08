pageextension 58155 ItemLedgerEntriesRRCGCI extends "Item Ledger Entries"
{
    layout
    {
        addlast(Control1)
        {
            //404 Nachverfolgung von Buchungen im System
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            field("Tasklet User RRCGCI"; Rec."Tasklet User RRCGCI")
            {
                ApplicationArea = all;
            }
            //404 Nachverfolgung von Buchungen im System
        }
        //550 Artikel - unter Posten - CZ Lieferschein Nummer einblenden
        addafter("Document No.")
        {
            field(VendorShipmentNoRRCGCI; Rec.VendorShipmentNoRRCGCI)
            {
                ApplicationArea = All;
            }
        }
        //550 Artikel - unter Posten - CZ Lieferschein Nummer einblenden
    }

    actions
    {
        // Add changes to page actions here
    }

    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        Rec.SetRange(PalletRRCGCI, false);
        Rec.FilterGroup(0);
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}