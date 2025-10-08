pageextension 58102 RRCGCIItemList extends "Item List"
{
    Editable = true;

    layout
    {
        modify(Control1)
        {
            Editable = false;
        }
        modify(Description)
        {
            StyleExpr = StyExp;
        }
        //1376 ++
        /*  addbefore(Control1)
         {
             field(SearchDescription; SearchDescription)
             {
                 ApplicationArea = all;
                 Caption = 'Search Description';

                 trigger OnValidate()
                 var
                     StringBuilder: TextBuilder;
                     SplitString: List of [Text];
                     SubString: Text;
                     i: Integer;
                     FiltetString: Text;
                 begin
                     SplitString := SearchDescription.Split(' ');
                     foreach SubString IN SplitString do begin
                         i += 1;
                         If i = 1 then
                             StringBuilder.Append('@*' + SubString + '*')
                         else
                             StringBuilder.Append('&@*' + SubString + '*')
                     end;
                     FiltetString := StringBuilder.ToText();
                     IF FiltetString <> '' then
                         Rec.SetFilter(Description, FiltetString)
                     else
                         Rec.SetFilter(Description, SearchDescription);
                     CurrPage.Update();
                 end;
             }
         } */
        //1376 --
        addafter(Type)
        {
            //345 Item overview - show "last used with SO no"
            field(LastusedonSalesOrderNoRRCGCI; Rec.LastusedonSalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
            }
            //345 Item overview - show "last used with SO no"
            field("Qty. on Sales Order"; Rec."Qty. on Sales Order")
            {
                ApplicationArea = all;
            }

            field("RRCG CI Parent Category"; Rec."RRCG CI Parent Category")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Item Category Code', DEU = 'Artikelkategoriecode';
                Visible = false;
            }
            field("RRCG CI Parent Category Desc."; Rec."RRCG CI Parent Category Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Item Category', DEU = 'Artikelkategorie';
            }
            field("RRCG CI Item Category Code"; Rec."RRCG CI Item Category")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Item Type Code', DEU = 'Artikeltypcode';
                Visible = false;
            }
            field("RRCG CI Item Category Desc"; Rec."RRCG CI Item Category Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Item Type', DEU = 'Artikeltyp';
            }
            field("RRCG CI Item Mixture No."; Rec."RRCG CI Item Mixture No.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Mixture No.', DEU = 'Mischungsnr.';
            }

            field(ItemSurface; rec."RRCG CI Surface")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Surface Code', DEU = 'Oberflächecode';
                Visible = false;
            }

            field("RRCG CI Surface Desc."; Rec."RRCG CI Surface Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Surface', DEU = 'Oberfläche';
            }
            field("RRCG CI Edges"; Rec."RRCG CI Edges")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Edge Code', DEU = 'Kantencode';
                Visible = false;
            }
            field("RRCG CI Edges Desc."; Rec."RRCG CI Edges Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Edges', DEU = 'Kanten';
            }
            field("RRCG CI Complexity"; Rec."RRCG CI Complexity")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Complexity Code', DEU = 'Komplexität Code';
                Visible = false;
            }
            field("RRCG CI Complexity Desc."; Rec."RRCG CI Complexity Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Complexity', DEU = 'Komplexität';
            }

            field("RRCG CI Concrete Grade"; Rec."RRCG CI Concrete Grade")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Concrete grade code', DEU = 'Betongüte code';
                Visible = false;
            }
            field("RRCG CI Concrete Grade Desc."; Rec."RRCG CI Concrete Grade Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Concrete grade', DEU = 'Betongüte';
            }
            field("RRCG CI Exposure Class"; Rec."RRCG CI Exposure Class")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Exposure class Code', DEU = 'Expositionsklassecode';
                Visible = false;
            }
            field("RRCG CI Exposure Class Desc."; Rec."RRCG CI Exposure Class Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Exposure class', DEU = 'Expositionsklasse';
            }
            field("RRCG CI Exposed Concrete Class"; Rec."RRCG CI Exposed Concrete Class")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Exposed Concrete Class Code', DEU = 'Sichtbetonklasse Code';
                Visible = false;
            }
            field("RRCG CI Expsed Cont Cls Desc."; Rec."RRCG CI Expsed Cont Cls Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Exposed Concrete Class', DEU = 'Sichtbetonklasse';
            }
            field("RRCG CI Reinforcement"; Rec."RRCG CI Reinforcement")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Reinforcement Code', DEU = 'Armierung Code';
                Visible = false;
            }
            field("RRCG CI Reinforcement Desc."; Rec."RRCG CI Reinforcement Desc.")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Reinforcement', DEU = 'Armierung';
            }
            field(Dimensions; Rec."RRCG CI Dimension")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Dimensions', DEU = 'Abmessungen (cm)';
            }
            //1391 ++
            // field("Qty. on Purch. Order RRCGCI"; Rec."Qty. on Purch. Order")
            // {
            //     ApplicationArea = all;
            // }
            //1391 --
            field("RRCG CI Fitting Pc"; rec."RRCG CI Fitting Pc")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Fitting Pieces Code', DEU = 'Passstück Code';
                Visible = false;
            }
            //field("RRCG CI Fitting Pc Desc."; rec."RRCG CI Fitting Pc Desc.")
            //{
            //ApplicationArea = all;
            //CaptionML = ENU = 'Fitting Pieces', DEU = 'Passstück';

            //}
            field("RRCG CI Type"; rec."RRCG CI Type")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Type', DEU = 'Typbezeichnung';
            }

            //1304 ++
            // field("RRCG CI Weight"; Rec."RRCG CI Weight")
            // {
            //     ApplicationArea = all;
            //     //CaptionML = ENU = 'Weight (kg)', DEU = 'Gewicht (kg)';
            // }
            // field("RRCG CI Volume"; Rec."RRCG CI Volume")
            // {
            //     ApplicationArea = all;
            //     //CaptionML = ENU = 'Volume (dm3)', DEU = 'Volumen (dm3)';
            //     DecimalPlaces = 2;
            // }
            field("Net Weight"; Rec."Net Weight")
            {
                ApplicationArea = all;
            }
            field("Unit Volume"; Rec."Unit Volume")
            {
                ApplicationArea = all;
            }
            //1304 --
        }
        //1391 ++
        addafter(Dimensions)
        {
            field("Qty. on Purch. Order RRCGCI"; Rec."Qty. on Purch. Order")
            {
                ApplicationArea = all;
            }
        }
        //1391 --

        addafter("Vendor Item No.")
        {
            field(VendorPurchaseCostRRCGI; Rec.VendorPurchaseCostRRCGI)
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Vendor Purchase Cost', DEU = 'Einkaufskosten des Anbieters';
                Editable = false;
            }
        }
        addbefore(Control1901314507)
        {
            part(ItemSpecification_Lbl; ItemSpecificationRRCGCI)
            {
                Caption = 'Item Specification';
                ApplicationArea = all;
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        addafter("Inventory - Sales Back Orders")
        {
            //1556 ++ 04-09-2025 Pawan
            action("Inventory Sold")
            {
                ApplicationArea = All;
                Caption = 'Inventory Sold';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                //RunObject = Report InventorySoldSSI;
                trigger OnAction()
                var
                    item: Record Item;
                begin
                    Report.Run(Report::Inventory_SoldRRCGCI, true, false);
                end;
            }
            //1556 -- 04-09-2025 Pawan
            action("Item Lable")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                Caption = 'Item Label Stanglag';
                Visible = false;
                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item.SetRange("No.", Rec."No.");
                    IF Item.FindFirst() then
                        Report.RunModal(Report::LabelStanglagRRCG, true, false, Item);
                end;
            }
            action("Item Label New")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                Caption = 'Item Label Stanglag v1.10';
                Visible = false;
                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item.SetRange("No.", Rec."No.");
                    IF Item.FindFirst() then
                        Report.RunModal(Report::LabelStanglagRRCGNew, true, false, Item);
                end;
            }
            action("Item Label V. 1.20")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Report;
                Caption = 'Item Label';
                trigger OnAction()
                var
                    Item: Record Item;
                    ProductionOrderRec: Record "Production Order";
                    ItemLableSOItem: Report LabelStanglagSOV2RRCG;
                begin
                    ItemLableSOItem.PassRecFromProductionOrderConfigPage(1, Rec."No.", rec.LastusedonSalesOrderNoRRCGCI, true, true);//1253 
                    ItemLableSOItem.RunModal();


                end;
            }
            //616 commited
            action(StockValuationOP3)
            {
                ApplicationArea = all;
                Image = Report;
                Caption = 'Stock Valuation OP3';
                Promoted = true;
                PromotedCategory = Report;
                RunObject = report StockValuationOP3ReportRRCGCI;
            }
            //616 commited
            //615 commited
            action(StockValuation)
            {
                ApplicationArea = all;
                Image = Report;
                Caption = 'Stock Valuation';
                Promoted = true;
                PromotedCategory = Report;
                RunObject = report StockValuationReportRRCGCI;
            }
            //615 commited

            //Testing
            /*
            action(testing)
            {
                ApplicationArea = all;
                Caption = 'ELO';
                Promoted = true;
                PromotedCategory = Process;
            
                trigger OnAction()
                var
                    ELODRRCG: Codeunit ELODRRCGOpportunityRRCGCI;
                begin
                    ELODRRCG.FindAndSetELODocumentId();
                end;

            }
            */
            //Testing
        }
    }

    /*
        local procedure GetVendorPurchasePrice(): Decimal
        var
            PriceListLine: Record "Price List Line";
            CatelogSetupRec: Record "Nonstock Item Setup";
        begin
            if rec."Vendor No." <> '' then begin
                CatelogSetupRec.Get();
                if CatelogSetupRec."RRCG CI Default Vendor No." = rec."Vendor No." then begin
                    PriceListLine.SetCurrentKey("Starting Date");
                    PriceListLine.SetAscending("Starting Date", false);
                    PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
                    PriceListLine.SetRange("Asset No.", rec."No.");
                    PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
                    PriceListLine.SetRange("Source No.", rec."Vendor No.");
                    PriceListLine.SetRange("Unit of Measure Code", rec."Base Unit of Measure");
                    if PriceListLine.FindFirst() then begin
                        exit(PriceListLine."Direct Unit Cost");
                    end;
                end;
            end;
        end;
     */

    //363 Increase font size +2 for "Sales Order confirmation WITHOUT prices"
    trigger OnAfterGetRecord()
    begin
        IF (CopyStr(Rec."No.", 1, 1) = '2') then
            StyExp := 'Strong'
        else
            StyExp := 'Standard';
    end;
    //363 Increase font size +2 for "Sales Order confirmation WITHOUT prices"

    var
        SearchDescription: Text;
        StyExp: Text;
}