pageextension 58193 WarehouseReceiptRRCGCI extends "Warehouse Receipt"
{
    layout
    {
        addafter(WhseReceiptLines)
        {
            part(PalletSubfromRRCGCI; PalletSubfromPurchaseRRCGCI)
            {
                Caption = 'Pallet Lines';
                SubPageLink = WarehouseShipmentNoRRCGCI = field("No.");
                ApplicationArea = all;
            }
        }
        addlast(General)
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
        //825 Wareneingang - Felder nach verbuchen der Artikeln auf null setzen
        modify("Vendor Shipment No.")
        {
            ShowMandatory = true;
        }
        //825 Wareneingang - Felder nach verbuchen der Artikeln auf null setzen
    }

    //484 Wareneingangsformular - aus Verkaufsreklamationen - für Gutschriften
    actions
    {
        //805 Change log mgt merger by Masroor

        addlast("&Receipt")
        {
            action(ChangeLogRRCGCI)
            {
                ApplicationArea = All;
                Image = ChangeLog;
                Caption = 'Change Log';
                Enabled = rec."No." <> '';
                trigger OnAction()
                var
                    GenFunc: Codeunit "RRCG LOG Generic Function";
                begin
                    GenFunc.OpenChangeLog(7316, 7317, rec."No.");
                end;
            }
        }
        //805 Change log mgt merger by Masroor

        modify(PreviewPosting)
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin

                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
            end;
        }
        addafter("&Print")
        {
            action(WarehouseRecipts)
            {
                Caption = 'Receipt form';
                Image = Print;
                Promoted = true;
                PromotedCategory = Category4;
                ApplicationArea = all;
                trigger OnAction()
                var
                    WarehouseReceiptHeader: Record "Warehouse Receipt Header";
                begin
                    WarehouseReceiptHeader.SetRange("No.", Rec."No.");
                    Report.RunModal(Report::warehousereceipts, true, false, WarehouseReceiptHeader);
                end;
            }
        }
        //825 Wareneingang - Felder nach verbuchen der Artikeln auf null setzen
        modify("Post Receipt")
        {
            trigger OnBeforeAction()
            var

            begin
                if rec."Vendor Shipment No." = '' then
                    Error('Please enter Vendor Shipment No.');
            end;
        }
        //825 Wareneingang - Felder nach verbuchen der Artikeln auf null setzen
    }
    //484 Wareneingangsformular - aus Verkaufsreklamationen - für Gutschriften
    trigger OnAfterGetCurrRecord()
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        CustomerVendorNO: Text;
        SalesHeader: Record "Sales Header";
    begin
        WarehouseReceiptLine.SetRange("No.", Rec."No.");
        IF WarehouseReceiptLine.FindFirst() then;
        if WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Purchase Order" then begin
            PurchaseHeader.SetRange("No.", WarehouseReceiptLine."Source No.");
            If PurchaseHeader.FindFirst() then
                CustomerVendorNO := PurchaseHeader."Buy-from Vendor No.";
        end;
        if WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Purchase Order" then begin
            SalesHeader.SetRange("No.", WarehouseReceiptLine."Source No.");
            if SalesHeader.FindFirst() then
                CustomerVendorNO := PurchaseHeader."Sell-to Customer No.";
        end;
        CurrPage.PalletSubfromRRCGCI.Page.DatacaptureFromWarehouseShipment(Rec."Posting Date", Rec."No.", CustomerVendorNO, Rec."Vendor Shipment No.");
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}