import Byte
import ISO
import ISO_32000
import ISO_32000_12_Interactive_features
import ISO_32000_14_Document_interchange
import ISO_32000_3_Terms_and_definitions
import ISO_32000_7_Syntax
import ISO_32000_8_Graphics
import ISO_32000_9_Text
import ISO_32000_Annex_D
import Testing

@Suite
struct `ISO.32000.2.Path Tests` {

    @Test
    func `old number paths 1 name the same types`() {
        #expect(
            ISO.`32000`.`12`.self
                == ISO.`32000`.`2`.InteractiveFeatures.self
        )
        #expect(
            ISO.`32000`.`12`.`1`.self
                == ISO.`32000`.`2`.InteractiveFeatures.General.self
        )
        #expect(
            ISO.`32000`.`12`.`10`.self
                == ISO.`32000`.`2`.InteractiveFeatures.GeospatialFeatures.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.Boundary.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Boundary.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.Direction.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Direction.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.EnforceableSetting.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.EnforceableSetting.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.NonFullScreenPageMode.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.NonFullScreenPageMode.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.PageRange.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.PageRange.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.Print.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.Print.Duplex.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Duplex.self
        )
        #expect(
            ISO.`32000`.`12`.`2`.Print.Scaling.self
                == ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Print.Scaling.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.Collection.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.Collection.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.CollectionFieldSubtype.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionFieldSubtype.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.CollectionSort.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionSort.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.CollectionView.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.CollectionView.self
        )
        #expect(
            ISO.`32000`.`12`.`3`.NavigatorLayout.self
                == ISO.`32000`.`2`.InteractiveFeatures.DocumentLevelNavigation.NavigatorLayout.self
        )
        #expect(
            ISO.`32000`.`12`.`4`.self
                == ISO.`32000`.`2`.InteractiveFeatures.PageLevelNavigation.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Appearance.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Appearance.Entry.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Appearance.Entry.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Border.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Border.Effect.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Effect.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Border.Effect.Kind.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Effect.Kind.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Border.Style.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Border.Style.Kind.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Border.Style.Kind.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.LineEnding.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.LineEnding.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Markup.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Markup.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.Markup.ReplyType.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.Markup.ReplyType.self
        )
        #expect(
            ISO.`32000`.`12`.`5`.TabOrder.self
                == ISO.`32000`.`2`.InteractiveFeatures.Annotations.TabOrder.self
        )
        #expect(
            ISO.`32000`.`12`.`6`.self
                == ISO.`32000`.`2`.InteractiveFeatures.Actions.self
        )
        #expect(
            ISO.`32000`.`12`.`7`.self
                == ISO.`32000`.`2`.InteractiveFeatures.Forms.self
        )
        #expect(
            ISO.`32000`.`12`.`8`.self
                == ISO.`32000`.`2`.InteractiveFeatures.DigitalSignatures.self
        )
        #expect(
            ISO.`32000`.`12`.`9`.self
                == ISO.`32000`.`2`.InteractiveFeatures.MeasurementProperties.self
        )
        #expect(
            ISO.`32000`.`14`.self
                == ISO.`32000`.`2`.DocumentInterchange.self
        )
        #expect(
            ISO.`32000`.`14`.`3`.self
                == ISO.`32000`.`2`.DocumentInterchange.Metadata.self
        )
        #expect(
            ISO.`32000`.`14`.`3`.`3`.self
                == ISO.`32000`.`2`.DocumentInterchange.Metadata.DocumentInformationDictionary.self
        )
        #expect(
            ISO.`32000`.`14`.`8`.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.self
        )
        #expect(
            ISO.`32000`.`14`.`8`.`4`.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.self
        )
    }

    @Test
    func `old number paths 2 name the same types`() {
        #expect(
            ISO.`32000`.`14`.`8`.`4`.`8`.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.self
        )
        #expect(
            ISO.`32000`.`14`.`8`.`4`.`8`.`3`.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.TableStructureTypes.self
        )
        #expect(
            ISO.`32000`.`14`.`8`.`4`.`8`.`4`.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.self
        )
        #expect(
            ISO.`32000`.`14`.`8`.`4`.`8`.`4`.Caption.self
                == ISO.`32000`.`2`.DocumentInterchange.TaggedPDF.StandardStructureTypes.OtherStructureTypes.CaptionStructureType.Caption.self
        )
        #expect(
            ISO.`32000`.`3`.self
                == ISO.`32000`.`2`.TermsAndDefinitions.self
        )
        #expect(
            ISO.`32000`.`3`.`Binary data`<[Byte]>.self
                == ISO.`32000`.`2`.TermsAndDefinitions.`Binary data`<[Byte]>.self
        )
        #expect(
            ISO.`32000`.`3`.`Binary data`<[Byte]>.ArrayLiteralElement.self
                == ISO.`32000`.`2`.TermsAndDefinitions.`Binary data`<[Byte]>.ArrayLiteralElement.self
        )
        #expect(
            ISO.`32000`.`7`.self
                == ISO.`32000`.`2`.Syntax.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.self
                == ISO.`32000`.`2`.Syntax.Objects.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`10`.self
                == ISO.`32000`.`2`.Syntax.Objects.IndirectObjects.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.PDFNumber.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.PDFNumber.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.RealFormatStyle.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.RealFormatStyle.Failure.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.Failure.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.RealFormatStyle.Input.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.Input.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`3`.RealFormatStyle.Output.self
                == ISO.`32000`.`2`.Syntax.Objects.NumericObjects.RealFormatStyle.Output.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`5`.self
                == ISO.`32000`.`2`.Syntax.Objects.NameObjects.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.`8`.self
                == ISO.`32000`.`2`.Syntax.Objects.StreamObjects.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.Table.self
                == ISO.`32000`.`2`.Syntax.Objects.Table.self
        )
        #expect(
            ISO.`32000`.`7`.`3`.Table.`3`.self
                == ISO.`32000`.`2`.Syntax.Objects.Table.EscapeSequencesInLiteralStrings.self
        )
        #expect(
            ISO.`32000`.`7`.`5`.self
                == ISO.`32000`.`2`.Syntax.FileStructure.self
        )
        #expect(
            ISO.`32000`.`7`.`5`.`2`.self
                == ISO.`32000`.`2`.Syntax.FileStructure.FileHeader.self
        )
        #expect(
            ISO.`32000`.`7`.`7`.self
                == ISO.`32000`.`2`.Syntax.DocumentStructure.self
        )
        #expect(
            ISO.`32000`.`7`.`7`.`3`.self
                == ISO.`32000`.`2`.Syntax.DocumentStructure.PageTree.self
        )
        #expect(
            ISO.`32000`.`7`.`9`.self
                == ISO.`32000`.`2`.Syntax.CommonDataStructures.self
        )
        #expect(
            ISO.`32000`.`7`.`9`.`4`.self
                == ISO.`32000`.`2`.Syntax.CommonDataStructures.Dates.self
        )
        #expect(
            ISO.`32000`.`7`.`9`.`5`.self
                == ISO.`32000`.`2`.Syntax.CommonDataStructures.Rectangles.self
        )
        #expect(
            ISO.`32000`.`8`.self
                == ISO.`32000`.`2`.Graphics.self
        )
        #expect(
            ISO.`32000`.`8`.`3`.self
                == ISO.`32000`.`2`.Graphics.CoordinateSystems.self
        )
        #expect(
            ISO.`32000`.`8`.`3`.`2`.self
                == ISO.`32000`.`2`.Graphics.CoordinateSystems.CoordinateSpaces.self
        )
        #expect(
            ISO.`32000`.`8`.`3`.`2`.`3`.self
                == ISO.`32000`.`2`.Graphics.CoordinateSystems.CoordinateSpaces.UserSpace.self
        )
        #expect(
            ISO.`32000`.`8`.`4`.self
                == ISO.`32000`.`2`.Graphics.GraphicsState.self
        )
        #expect(
            ISO.`32000`.`8`.`4`.Operator.self
                == ISO.`32000`.`2`.Graphics.GraphicsState.Operator.self
        )
        #expect(
            ISO.`32000`.`8`.`6`.self
                == ISO.`32000`.`2`.Graphics.ColourSpaces.self
        )
        #expect(
            ISO.`32000`.`8`.`6`.`4`.self
                == ISO.`32000`.`2`.Graphics.ColourSpaces.DeviceColourSpaces.self
        )
        #expect(
            ISO.`32000`.`8`.`6`.`4`.`2`.self
                == ISO.`32000`.`2`.Graphics.ColourSpaces.DeviceColourSpaces.DeviceGrayColourSpace.self
        )
        #expect(
            ISO.`32000`.`8`.`6`.`4`.`3`.self
                == ISO.`32000`.`2`.Graphics.ColourSpaces.DeviceColourSpaces.DeviceRGBColourSpace.self
        )
        #expect(
            ISO.`32000`.`8`.`6`.`4`.`4`.self
                == ISO.`32000`.`2`.Graphics.ColourSpaces.DeviceColourSpaces.DeviceCMYKColourSpace.self
        )
        #expect(
            ISO.`32000`.`8`.`9`.self
                == ISO.`32000`.`2`.Graphics.Images.self
        )
        #expect(
            ISO.`32000`.`9`.self
                == ISO.`32000`.`2`.Text.self
        )
    }

    @Test
    func `old number paths 3 name the same types`() {
        #expect(
            ISO.`32000`.`9`.`3`.self
                == ISO.`32000`.`2`.Text.TextStateParametersAndOperators.self
        )
        #expect(
            ISO.`32000`.`9`.`4`.self
                == ISO.`32000`.`2`.Text.TextObjects.self
        )
        #expect(
            ISO.`32000`.`9`.`4`.`4`.self
                == ISO.`32000`.`2`.Text.TextObjects.TextSpaceDetails.self
        )
        #expect(
            ISO.`32000`.`9`.`4`.`4`.TextSpace.self
                == ISO.`32000`.`2`.Text.TextObjects.TextSpaceDetails.TextSpace.self
        )
        #expect(
            ISO.`32000`.`9`.`4`.Displacement.self
                == ISO.`32000`.`2`.Text.TextObjects.Displacement.self
        )
        #expect(
            ISO.`32000`.`9`.`4`.Displacement.Spacing.self
                == ISO.`32000`.`2`.Text.TextObjects.Displacement.Spacing.self
        )
        #expect(
            ISO.`32000`.`9`.`6`.self
                == ISO.`32000`.`2`.Text.SimpleFonts.self
        )
        #expect(
            ISO.`32000`.`9`.`8`.self
                == ISO.`32000`.`2`.Text.FontDescriptors.self
        )
        #expect(
            ISO.`32000`.`9`.`8`.Descriptor.self
                == ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.self
        )
        #expect(
            ISO.`32000`.`9`.`8`.Descriptor.BoundingBox.self
                == ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.BoundingBox.self
        )
        #expect(
            ISO.`32000`.`9`.`8`.Descriptor.Options.self
                == ISO.`32000`.`2`.Text.FontDescriptors.Descriptor.Options.self
        )
        #expect(
            ISO.`32000`.`9`.`8`.FontDesign.self
                == ISO.`32000`.`2`.Text.FontDescriptors.FontDesign.self
        )
    }

    @Test
    func `old top-level paths 1 name the same types`() {
        #expect(
            ISO.`32000`.Action.self
                == ISO.`32000`.`2`.Action.self
        )
        #expect(
            ISO.`32000`.Annotation.self
                == ISO.`32000`.`2`.Annotation.self
        )
        #expect(
            ISO.`32000`.Article.self
                == ISO.`32000`.`2`.Article.self
        )
        #expect(
            ISO.`32000`.COS.self
                == ISO.`32000`.`2`.COS.self
        )
        #expect(
            ISO.`32000`.CarouselObjectSystem.self
                == ISO.`32000`.`2`.CarouselObjectSystem.self
        )
        #expect(
            ISO.`32000`.Color.self
                == ISO.`32000`.`2`.Color.self
        )
        #expect(
            ISO.`32000`.Content.self
                == ISO.`32000`.`2`.Content.self
        )
        #expect(
            ISO.`32000`.Controls.self
                == ISO.`32000`.`2`.Controls.self
        )
        #expect(
            ISO.`32000`.Date.self
                == ISO.`32000`.`2`.Date.self
        )
        #expect(
            ISO.`32000`.Destination.self
                == ISO.`32000`.`2`.Destination.self
        )
        #expect(
            ISO.`32000`.Document.self
                == ISO.`32000`.`2`.Document.self
        )
        #expect(
            ISO.`32000`.File.self
                == ISO.`32000`.`2`.File.self
        )
        #expect(
            ISO.`32000`.Font.self
                == ISO.`32000`.`2`.Font.self
        )
        #expect(
            ISO.`32000`.FontDesign.self
                == ISO.`32000`.`2`.FontDesign.self
        )
        #expect(
            ISO.`32000`.Form.self
                == ISO.`32000`.`2`.Form.self
        )
        #expect(
            ISO.`32000`.Geospatial.self
                == ISO.`32000`.`2`.Geospatial.self
        )
        #expect(
            ISO.`32000`.GlyphName.self
                == ISO.`32000`.`2`.GlyphName.self
        )
        #expect(
            ISO.`32000`.Graphics.self
                == ISO.`32000`.`2`.Graphics.self
        )
        #expect(
            ISO.`32000`.GraphicsState.self
                == ISO.`32000`.`2`.GraphicsState.self
        )
        #expect(
            ISO.`32000`.Image.self
                == ISO.`32000`.`2`.Image.self
        )
        #expect(
            ISO.`32000`.Label.self
                == ISO.`32000`.`2`.Label.self
        )
        #expect(
            ISO.`32000`.MacExpert<[Byte]>.self
                == ISO.`32000`.`2`.MacExpert<[Byte]>.self
        )
        #expect(
            ISO.`32000`.MacExpertEncoding.self
                == ISO.`32000`.`2`.MacExpertEncoding.self
        )
        #expect(
            ISO.`32000`.MacRoman<[Byte]>.self
                == ISO.`32000`.`2`.MacRoman<[Byte]>.self
        )
        #expect(
            ISO.`32000`.MacRomanEncoding.self
                == ISO.`32000`.`2`.MacRomanEncoding.self
        )
        #expect(
            ISO.`32000`.Measurement.self
                == ISO.`32000`.`2`.Measurement.self
        )
        #expect(
            ISO.`32000`.Navigation.self
                == ISO.`32000`.`2`.Navigation.self
        )
        #expect(
            ISO.`32000`.Outline.self
                == ISO.`32000`.`2`.Outline.self
        )
        #expect(
            ISO.`32000`.PDFDoc<[Byte]>.self
                == ISO.`32000`.`2`.PDFDoc<[Byte]>.self
        )
        #expect(
            ISO.`32000`.PDFDocEncoding.self
                == ISO.`32000`.`2`.PDFDocEncoding.self
        )
        #expect(
            ISO.`32000`.Page.self
                == ISO.`32000`.`2`.Page.self
        )
        #expect(
            ISO.`32000`.Replacement.self
                == ISO.`32000`.`2`.Replacement.self
        )
        #expect(
            ISO.`32000`.Resources.self
                == ISO.`32000`.`2`.Resources.self
        )
        #expect(
            ISO.`32000`.Signature.self
                == ISO.`32000`.`2`.Signature.self
        )
        #expect(
            ISO.`32000`.Space.self
                == ISO.`32000`.`2`.Space.self
        )
        #expect(
            ISO.`32000`.Standard<[Byte]>.self
                == ISO.`32000`.`2`.Standard<[Byte]>.self
        )
        #expect(
            ISO.`32000`.StandardEncoding.self
                == ISO.`32000`.`2`.StandardEncoding.self
        )
        #expect(
            ISO.`32000`.StreamCompression.self
                == ISO.`32000`.`2`.StreamCompression.self
        )
        #expect(
            ISO.`32000`.Symbol<[Byte]>.self
                == ISO.`32000`.`2`.Symbol<[Byte]>.self
        )
        #expect(
            ISO.`32000`.SymbolEncoding.self
                == ISO.`32000`.`2`.SymbolEncoding.self
        )
    }

    @Test
    func `old top-level paths 2 name the same types`() {
        #expect(
            ISO.`32000`.TBody.self
                == ISO.`32000`.`2`.TBody.self
        )
        #expect(
            ISO.`32000`.TD.self
                == ISO.`32000`.`2`.TD.self
        )
        #expect(
            ISO.`32000`.TFoot.self
                == ISO.`32000`.`2`.TFoot.self
        )
        #expect(
            ISO.`32000`.TH.self
                == ISO.`32000`.`2`.TH.self
        )
        #expect(
            ISO.`32000`.THead.self
                == ISO.`32000`.`2`.THead.self
        )
        #expect(
            ISO.`32000`.TR.self
                == ISO.`32000`.`2`.TR.self
        )
        #expect(
            ISO.`32000`.Table.self
                == ISO.`32000`.`2`.Table.self
        )
        #expect(
            ISO.`32000`.Text.self
                == ISO.`32000`.`2`.Text.self
        )
        #expect(
            ISO.`32000`.TextSpace.self
                == ISO.`32000`.`2`.TextSpace.self
        )
        #expect(
            ISO.`32000`.TextStringEncoding.self
                == ISO.`32000`.`2`.TextStringEncoding.self
        )
        #expect(
            ISO.`32000`.Transform<Byte>.self
                == ISO.`32000`.`2`.Transform<Byte>.self
        )
        #expect(
            ISO.`32000`.Transition.self
                == ISO.`32000`.`2`.Transition.self
        )
        #expect(
            ISO.`32000`.Unencodable.self
                == ISO.`32000`.`2`.Unencodable.self
        )
        #expect(
            ISO.`32000`.UserSpace.self
                == ISO.`32000`.`2`.UserSpace.self
        )
        #expect(
            ISO.`32000`.Version.self
                == ISO.`32000`.`2`.Version.self
        )
        #expect(
            ISO.`32000`.Viewer.self
                == ISO.`32000`.`2`.Viewer.self
        )
        #expect(
            ISO.`32000`.WinAnsi<[Byte]>.self
                == ISO.`32000`.`2`.WinAnsi<[Byte]>.self
        )
        #expect(
            ISO.`32000`.WinAnsiEncoding.self
                == ISO.`32000`.`2`.WinAnsiEncoding.self
        )
        #expect(
            ISO.`32000`.Writer.self
                == ISO.`32000`.`2`.Writer.self
        )
        #expect(
            ISO.`32000`.ZapfDingbats<[Byte]>.self
                == ISO.`32000`.`2`.ZapfDingbats<[Byte]>.self
        )
        #expect(
            ISO.`32000`.ZapfDingbatsEncoding.self
                == ISO.`32000`.`2`.ZapfDingbatsEncoding.self
        )
    }
}
