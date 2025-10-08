pageextension 58135 PostedSalesShipment extends "Posted Sales Shipment"
{
    layout
    {
        addafter("Work Description")
        {
            field("RRCG CI Tech. Consultant Name"; Rec."RRCG CI Tech. Consultant Name")
            {
                ApplicationArea = All;
            }
            //1034
            field(ELODocumentIdRRCGCI; Rec.ELODocumentIdRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ELODocumentStatusTextRRCGCI; Rec.ELODocumentStatusTextRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ELODocumentStatusCodeRRCGCI; Rec.ELODocumentStatusCodeRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //1034
        }
        addafter(Billing)
        {
            part(pallet; PalletTransactionsRRCGCI)
            {
                Caption = 'Pallet Lines';
                ApplicationArea = all;
                SubPageLink = PelletSourceNoRRCGI = FIELD("No.");
            }
        }
    }
    //468 Ansichten in verschiedenen Bereichen
    actions
    {
        addlast(processing)
        {
            action(NoofInvoice)
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoices';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = PostedShipment;
                // RunObject = Page "Posted Sales Invoices";
                // RunPageLink = "Order No." = FIELD("Order No.");
                // RunPageView = SORTING("Order No.");
                trigger OnAction()
                var
                    Postedsalesinvoices: Record "Sales Invoice Header";
                    ItemLedEntry: Record "Item Ledger Entry";
                    SalesShipmentLine: Record "Sales Shipment Line";
                    InvoiceText: Text;
                    ValueEntry2: Record "Value Entry";
                begin
                    InvoiceText := '';
                    SalesShipmentLine.SetRange("Document No.", Rec."No.");
                    SalesShipmentLine.SetFilter("Quantity Invoiced", '>%1', 0);
                    if SalesShipmentLine.FindSet() then
                        repeat
                            ItemLedEntry.Reset();
                            ItemLedEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
                            ItemLedEntry.SetRange("Item No.", SalesShipmentLine."No.");
                            ItemLedEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
                            ItemLedEntry.SetRange("Document Type", ItemLedEntry."Document Type"::"Sales Shipment");
                            if ItemLedEntry.FindFirst() then begin
                                ValueEntry2.SetRange("Item Ledger Entry No.", ItemLedEntry."Entry No.");
                                ValueEntry2.SetRange("Document Type", ValueEntry2."Document Type"::"Sales Invoice");
                                IF ValueEntry2.FindFirst() then begin
                                    IF InvoiceText <> '' then
                                        InvoiceText := ValueEntry2."Document No." + '|' + InvoiceText
                                    else
                                        InvoiceText := ValueEntry2."Document No.";
                                end;
                            end;
                        until SalesShipmentLine.Next() = 0;

                    IF InvoiceText <> '' then begin
                        Postedsalesinvoices.SetFilter("No.", InvoiceText);
                        Page.Run(Page::"Posted Sales Invoices", Postedsalesinvoices);
                    end;
                end;
            }
            //556
            action(LogEntriesDetails)
            {
                Caption = 'Change Log';
                ApplicationArea = All;
                Image = ChangeLog;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ChangeLogEntry: Record "Change Log Entry";
                begin
                    ChangeLogEntry.SetFilter("Primary Key Field 1 Value", Rec."No.");
                    if ChangeLogEntry.FindSet() then begin
                        Page.Run(Page::"Change Log Entries", ChangeLogEntry);
                    end;
                end;
            }
            //556
        }
    }
    //468 Ansichten in verschiedenen Bereichen
}