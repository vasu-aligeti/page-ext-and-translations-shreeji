pageextension 58117 GeneralJournalRRCGCI extends "General Journal"
{
    // 1403 ++
    actions
    {
        addlast(processing)
        {
            action(GetConsumption)
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Caption = 'Get Consumption';
                Image = ConsumptionJournal;
                Enabled = IsSameTemplateName;
                trigger OnAction()
                var
                    Startdate: Date;
                    Enddate: Date;
                    ItemLedgerEntries: Page "Item Ledger Entries";
                    ItemLedgerEntry: Record "Item Ledger Entry";
                    Item: Record Item;
                    InventoryPostingSetup: Record "Inventory Posting Setup";
                    GenJournalLine: Record "Gen. Journal Line";
                    LineNo: Integer;
                    ConsumptionDateRRCGCI: Page ConsumptionDateRRCGCI;
                begin
                    Startdate := 0D;
                    Enddate := 0D;
                    if ConsumptionDateRRCGCI.RunModal() = Action::OK then begin
                        Startdate := ConsumptionDateRRCGCI.GetStartDate();
                        Enddate := ConsumptionDateRRCGCI.GetEndDate();
                        InsertConsumptionLines(StartDate, EndDate);
                    end;
                end;
            }
        }
    }

    procedure InsertConsumptionLines(StartDate: Date; EndDate: Date)
    var
        // ItemLedgerEntry: Record "Item Ledger Entry";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentNo: Code[20];
        InventorySetup: Record "Inventory Setup";
        DimensionBufferRRCGCI: Record DimensionBufferRRCGCI;
        TotalCostAmtAct: Decimal;
        GLEntry: Record "G/L Entry";
    begin
        InventorySetup.Get();
        GLEntry.SetRange("G/L Account No.", InventorySetup.GLAccountNo);
        GLEntry.SetFilter("Prod. Order No.", '<>%1', '');
        GLEntry.SetRange("Posting Date", Startdate, Enddate);
        if GLEntry.FindSet() then
            repeat
                DimensionBufferRRCGCI.Init();
                GLEntry.CalcFields("Shortcut Dimension 3 Code", "Shortcut Dimension 4 Code");
                DimensionBufferRRCGCI."Shortcut Dimension 3 Code" := GLEntry."Shortcut Dimension 3 Code";
                DimensionBufferRRCGCI."Shortcut Dimension 4 Code" := GLEntry."Shortcut Dimension 4 Code";
                if Not DimensionBufferRRCGCI.Insert() then
                    DimensionBufferRRCGCI.Modify();
            until GLEntry.Next() = 0;



        GLEntry.Reset();
        Clear(LineNo);
        Clear(TotalCostAmtAct);
        Clear(DocumentNo);
        if DimensionBufferRRCGCI.FindSet() then
            repeat
                Clear(TotalCostAmtAct);
                Clear(DocumentNo);
                LineNo += 10000;

                GLEntry.SetRange("Posting Date", Startdate, Enddate);
                GLEntry.SetRange("G/L Account No.", InventorySetup.GLAccountNo);
                GLEntry.SetFilter("Prod. Order No.", '<>%1', '');
                GLEntry.SetRange("Shortcut Dimension 3 Code", DimensionBufferRRCGCI."Shortcut Dimension 3 Code");
                GLEntry.SetRange("Shortcut Dimension 4 Code", DimensionBufferRRCGCI."Shortcut Dimension 4 Code");
                if GLEntry.FindSet() then
                    if GLEntry.CalcSums(Amount) then
                        TotalCostAmtAct := GLEntry.Amount;



                GenJournalLine.Init();
                GenJournalLine."Journal Template Name" := InventorySetup.JournalTemplate;
                GenJournalLine.Validate("Journal Batch Name", InventorySetup.JournalBatch);
                GenJournalLine.Validate("Posting Date", Today);
                GenJournalLine."Line No." := LineNo;
                DocumentNo := GetNextNo(InventorySetup.JournalTemplate);
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine.Validate("Account Type", GenJournalLine."Account Type"::"G/L Account");
                GenJournalLine.Validate("Account No.", InventorySetup.MaterialabweichungRHB);
                GenJournalLine.Validate("Bal. Account Type", GenJournalLine."Bal. Account Type"::"G/L Account");
                GenJournalLine.Validate("Bal. Account No.", InventorySetup.Materialverbrauchskonto);
                GenJournalLine.Validate(Amount, TotalCostAmtAct);
                GenJournalLine.Validate("Dimension Set ID", GLEntry."Dimension Set ID");
                GenJournalLine.Description := 'Lagerverbrauch RHB Fertigung ' + FORMAT(WorkDate(), 0, '<Month,2>/<Year,2>');
                GenJournalLine.Insert(true);
            until DimensionBufferRRCGCI.Next() = 0;

    end;

    local procedure GetNextNo(JournalTemplate: Code[10]): Code[20]
    var
        NoSeriesMgt: Codeunit "No. Series";
        GenJourTempl: Record "Gen. Journal Template";
        NextNumber: Code[20];
    begin
        Clear(NextNumber);
        GenJourTempl.Get(JournalTemplate);
        GenJourTempl.TestField("No. Series");
        NextNumber := NoSeriesMgt.PeekNextNo(GenJourTempl."No. Series", WorkDate());
        exit(NextNumber);
    end;
    // 1403 --

    trigger OnAfterGetCurrRecord()
    var
        InventorySetup: Record "Inventory Setup";
    begin
        IsSameTemplateName := false;
        if InventorySetup.Get() then
            if InventorySetup.JournalBatch = CurrentJnlBatchName then
                IsSameTemplateName := true;

    end;

    var
        IsSameTemplateName: Boolean;
}
