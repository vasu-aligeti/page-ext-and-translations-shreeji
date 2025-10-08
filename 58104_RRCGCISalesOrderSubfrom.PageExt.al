pageextension 58104 RRCGCISalesLine extends "Sales Order Subform"
{
    layout
    {
        //974    Spalte in Verkaufsauftrag einfügen "Zulagen"
        addbefore(Quantity)
        {
            field(Indicator; Rec.Indicator)
            {
                ApplicationArea = all;
            }
        }

        //974     Spalte in Verkaufsauftrag einfügen "Zulagen"
        //694
        addafter("Unit of Measure Code")
        {
            field("RRCG CI Type"; rec.RRCGCIType)
            {
                ApplicationArea = all;
            }
        }
        //694
        addafter(Description)
        {
            field("RRCG CI Dimension"; Rec."RRCG CI Dimension")
            {
                //CaptionML = ENU = 'Dimensions (cm)', DEU = 'Abmessungen (cm)';
                ApplicationArea = all;
                Editable = false;
            }
        }
        //95 SO: rounding of sales price 2 commit
        addafter("Line Discount Amount")
        {
            field(RRCGCIDiscountedUnitPrice; Rec.RRCGCIDiscountedUnitPrice)
            {
                ApplicationArea = all;
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
        }
        //95 SO: rounding of sales price 2 commit
        //55 SO/ITEM: Set purchase price on ITEM Card
        modify("No.")
        {
            StyleExpr = StyExp;//871
            trigger OnAfterValidate()
            var
                AddonCharges: Record AddOnChargesRRCGCI;
            begin
                CurrPage.Update();
                GetItemDimension();
                //974   Spalte in Verkaufsauftrag einfügen "Zulagen"
                if rec.Type = Rec.Type::Item then begin
                    AddonCharges.SetRange(No, Rec."No.");
                    if AddonCharges.FindFirst() then begin
                        Rec.Indicator := '✔';
                        Rec.Modify();
                    end
                    else begin
                        Rec.Indicator := '─';
                        Rec.Modify();
                    end;
                end;
                //974    Spalte in Verkaufsauftrag einfügen "Zulagen"
            end;

            trigger OnAssistEdit()
            var
                Item: Record Item;
            begin
                Item.SetRange("No.", '200000', '599999');
                If Page.RunModal(Page::"Item Lookup", Item) = Action::LookupOK then
                    Rec.Validate("No.", Item."No.");
            end;
        }

        addbefore("No.")
        {
            field(RRCGLVPos; Rec.RRCGLVPos)
            {
                ApplicationArea = all;
            }
        }
        //51 SO: Provide new field "LV POS
        modify(FilteredTypeField)
        {
            trigger OnAfterValidate()
            var
                CatelogSetupRec: Record "Nonstock Item Setup";
            begin
                if rec.Type = rec.Type::"Charge (Item)" then begin
                    CatelogSetupRec.Get();
                    if CatelogSetupRec."RRCG CI Def. Sales Charge Acct" <> '' then begin
                        Rec.Validate("No.", CatelogSetupRec."RRCG CI Def. Sales Charge Acct");
                    end;
                end;
            end;
        }
        //404 Nachverfolgung von Buchungen im System
        addlast(Control1)
        {
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        //585 neue Spalte im VA hinzufgen "aktueller Lagerbestand"
        addafter("RRCG CI Dimension")
        {
            field(Inventory; Rec.Inventory)
            {
                ApplicationArea = All;
            }
        }
        //585 neue Spalte im VA hinzufgen "aktueller Lagerbestand"
        //404 Nachverfolgung von Buchungen im System
        //439 aus einer Bemerkung im Verkaufsauftrag soll keine Position mit Nr. werden
        addfirst(Control1)
        {
            field(POSRRCGCI; Rec.POSRRCGCI)
            {
                ApplicationArea = all;
                BlankZero = true;
            }
        }
        //439 aus einer Bemerkung im Verkaufsauftrag soll keine Position mit Nr. werden
    }

    actions
    {
        addafter(SelectMultiItems)
        {
            //974
            action("Update Indicator")
            {
                ApplicationArea = All;
                //Promoted = true;
                //PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                var
                    saleslinerec: Record "Sales Line";
                    AddonCharges: Record AddOnChargesRRCGCI;
                begin
                    saleslinerec.SetRange("Document Type", saleslinerec."Document Type"::Order);
                    saleslinerec.SetRange(Type, saleslinerec.Type::Item);
                    if saleslinerec.FindSet() then
                        repeat
                            AddonCharges.SetRange(No, saleslinerec."No.");
                            if AddonCharges.FindFirst() then begin
                                saleslinerec.Indicator := '✔';
                                saleslinerec.Modify()
                            end else begin
                                saleslinerec.Indicator := '─';
                                saleslinerec.Modify();
                            end;
                        until saleslinerec.Next() = 0;
                end;
            }
            //974
            action(CopyLineWithNewItemRRCGCI)
            {
                Caption = 'Copy Line with Copy Item';
                ApplicationArea = all;
                Image = Copy;
                trigger OnAction()
                var
                    Item: Record Item;
                    CopyItemRRCGCI: Codeunit CopyItemRRCGCI;
                    SalesLine: record "Sales Line";
                begin
                    //644
                    SalesLine.Reset();
                    CurrPage.SetSelectionFilter(SalesLine);
                    if SalesLine.FindSet() then
                        if (CopyStr(SalesLine."No.", 1, 1) = '2') then
                            Error('Artikel mit 2x Nummern dürfen nicht kopiert werden')

                        //644
                        else begin
                            IF (Rec.Type = Rec.Type::Item) and (Rec."No." <> '') then begin
                                IF Item.Get(Rec."No.") then begin
                                    CopyItemRRCGCI.SendsalesOrder(Rec);
                                    CopyItemRRCGCI.Run(Item);
                                end;
                            end;
                        end;
                end;
            }
        }

        //631 im Warenausgang nur bestimmte Artikel hinzufügen
        addlast("&Line")
        {
            action(CreateWarehouseShipment)
            {
                ApplicationArea = All;
                Caption = 'Create Warehouse Shipment';

                trigger OnAction()
                var
                    SalesHeaderRRCGCI: Record "Sales Header";
                    SalesLineRRCGCI: Record "Sales Line";
                    GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
                    BatchProcessingMgt: Codeunit "Batch Processing Mgt.";
                    NoOfSelected: Integer;
                    NoOfSkipped: Integer;
                    count: Integer;
                    WhseShipmentLinesRRCGCI: Record "Warehouse Shipment Line";

                begin
                    count := 0;
                    // SalesHeaderRRCGCI.SetRange("No.", Rec."Document No.");
                    SalesHeaderRRCGCI.SetRange(RunFromHeaderRRCGCI, true);
                    SalesHeaderRRCGCI.SetRange("Document Type", Rec."Document Type"::Order);
                    if SalesHeaderRRCGCI.FindFirst() then
                        if SalesHeaderRRCGCI.RunFromHeaderRRCGCI then begin
                            SalesHeaderRRCGCI.RunFromHeaderRRCGCI := false;
                            SalesHeaderRRCGCI.Modify();
                        end;
                    SalesHeaderRRCGCI.Reset();
                    SalesLineRRCGCI.Reset();
                    SalesLineRRCGCI.SetRange(HasWHShipmentRRCGCI, true);
                    if SalesLineRRCGCI.FindSet() then
                        repeat

                            SalesLineRRCGCI.HasWHShipmentRRCGCI := false;
                            SalesLineRRCGCI.Modify();
                        until SalesLineRRCGCI.Next() = 0;
                    //SalesLineRRCGCI.Reset();
                    CurrPage.SetSelectionFilter(SalesLineRRCGCI);
                    if SalesLineRRCGCI.FindSet() then begin
                        // if SalesLineRRCGCI.Count > 0 then
                        repeat
                            // if not SalesLineRRCGCI.HasWHShipmentRRCGCI then begin
                            WhseShipmentLinesRRCGCI.Reset();
                            WhseShipmentLinesRRCGCI.SetRange("Source Type", 37);
                            WhseShipmentLinesRRCGCI.SetRange("Source No.", SalesLineRRCGCI."Document No.");
                            WhseShipmentLinesRRCGCI.SetRange("Item No.", SalesLineRRCGCI."No.");
                            WhseShipmentLinesRRCGCI.SetRange("Source Line No.", SalesLineRRCGCI."Line No.");
                            WhseShipmentLinesRRCGCI.SetRange("Source Subtype", SalesLineRRCGCI."Document Type"::Order);
                            if not WhseShipmentLinesRRCGCI.FindFirst() then begin
                                SalesLineRRCGCI.HasWHShipmentRRCGCI := true;
                                count += 1;
                                SalesLineRRCGCI.Modify();
                            end;
                        until SalesLineRRCGCI.Next() = 0;

                        if count = 0 then
                            Error('The selected Lines has already Warehouse Shipment.');
                    end;

                    SalesHeaderRRCGCI.Reset();
                    SalesHeaderRRCGCI.SetRange("No.", Rec."Document No.");
                    if SalesHeaderRRCGCI.FindFirst() then;
                    if Rec.Inventory >= 0 then;
                    //releasing the order
                    NoOfSelected := SalesHeaderRRCGCI.Count;
                    SalesHeaderRRCGCI.SetFilter(Status, '<>%1', SalesHeaderRRCGCI.Status::Released);
                    NoOfSkipped := NoOfSelected - SalesHeaderRRCGCI.Count;
                    BatchProcessingMgt.BatchProcess(SalesHeaderRRCGCI, Codeunit::"Sales Manual Release", "Error Handling Options"::"Show Error", NoOfSelected, NoOfSkipped);
                    //releasing the order
                    ClearTotalSalesHeader();

                    GetSourceDocOutbound.CreateFromSalesOrder(SalesHeaderRRCGCI);

                    if not SalesHeaderRRCGCI.Find('=><') then
                        SalesHeaderRRCGCI.Init();
                end;
            }
            //870
            action(AttachItemRRCGCI)
            {
                Caption = 'Attach Item';
                Image = Attach;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    AttachItem(Rec);
                end;
            }
            //870
        } //631 im Warenausgang nur bestimmte Artikel hinzufügen
    }

    trigger OnAfterGetRecord()
    begin
        GetItemDimension();
        IsNonInventory();//871
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsNonInventory();//871
    end;

    trigger OnNewRecord(Temp: Boolean)
    begin
        rec.Type := rec.Type::Item;
    end;
    //871
    procedure IsNonInventory()
    var
        Item: record Item;
    begin
        if (rec."Document Type" = rec."Document Type"::Order) and (Rec.Type = rec.Type::Item) then begin
            Item.SetRange("No.", rec."No.");
            Item.SetFilter(Type, '=%1', Item.Type::"Non-Inventory");
            if Item.FindFirst() then begin
                if rec."Attached to Line No." = 0 then
                    StyExp := 'Ambiguous'
                else
                    StyExp := 'Standard';
            end
            else
                StyExp := 'Standard';
        end;
    end;
    //871
    local procedure SalesLinePerformManualRelease(var SalesHeader: Record "Sales Header")
    var
        BatchProcessingMgt: Codeunit "Batch Processing Mgt.";
        NoOfSelected: Integer;
        NoOfSkipped: Integer;
    begin
        NoOfSelected := SalesHeader.Count;
        SalesHeader.SetFilter(Status, '<>%1', SalesHeader.Status::Released);
        NoOfSkipped := NoOfSelected - SalesHeader.Count;
        BatchProcessingMgt.BatchProcess(SalesHeader, Codeunit::"Sales Manual Release", "Error Handling Options"::"Show Error", NoOfSelected, NoOfSkipped);
    end;

    local procedure GetItemDimension()
    begin
        if (rec.Type = rec.Type::Item) and (rec."No." <> '') then begin
            rec.CalcFields("RRCG CI Dimension");
        end;
    end;
    //870
    local procedure AttachItem(SalesLine: Record "Sales Line")
    var
        SalesLinesNonInventory: Record "Sales Line";
        SalesLinesInventory: Record "Sales Line";
    begin
        SalesLinesNonInventory.SetRange("Document No.", SalesLine."Document No.");
        SalesLinesNonInventory.SetRange("Document Type", SalesLine."Document Type");
        SalesLinesNonInventory.SetFilter(Quantity, '<>0');
        SalesLinesNonInventory.SetFilter(Type, '<>%1', SalesLinesNonInventory.Type::" ");
        SalesLinesNonInventory.SetFilter("Attached to Line No.", '0');
        SalesLinesNonInventory.SetRange(IsInventoryRRCGCI, false);
        if SalesLinesNonInventory.FindSet() then
            repeat
                SalesLinesInventory.SetRange("Document No.", SalesLinesNonInventory."Document No.");
                SalesLinesInventory.SetRange("Document Type", SalesLinesNonInventory."Document Type");
                SalesLinesInventory.SetRange("Line No.", 0, SalesLinesNonInventory."Line No.");
                SalesLinesInventory.SetRange(Type, SalesLinesInventory.Type::Item);
                SalesLinesInventory.SetRange(IsInventoryRRCGCI, true);
                if SalesLinesInventory.FindLast() then begin
                    SalesLinesNonInventory."Attached to Line No." := SalesLinesInventory."Line No.";
                    SalesLinesNonInventory.Modify();
                end;
            until SalesLinesNonInventory.Next() = 0;
    end;
    //870
    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;

    var
        StyExp: Text;//871
}