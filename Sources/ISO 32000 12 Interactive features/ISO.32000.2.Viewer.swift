public import ISO_32000_3_Terms_and_definitions

extension ISO.`32000`.`2` {

    public struct Viewer: Sendable, Hashable, Codable {

        public var hideToolbar: Bool

        public var hideMenubar: Bool

        public var hideWindowUI: Bool

        public var fitWindow: Bool

        public var centerWindow: Bool

        public var displayDocTitle: Bool

        public var nonFullScreenPageMode: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.NonFullScreenPageMode

        public var direction: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Direction

        public var view: View

        public var print: Print

        public var enforce: [ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.EnforceableSetting]

        public init(
            hideToolbar: Bool = false,
            hideMenubar: Bool = false,
            hideWindowUI: Bool = false,
            fitWindow: Bool = false,
            centerWindow: Bool = false,
            displayDocTitle: Bool = false,
            nonFullScreenPageMode: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.NonFullScreenPageMode = .useNone,
            direction: ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.Direction = .leftToRight,
            view: View = .init(),
            print: Print = .init(),
            enforce: [ISO.`32000`.`2`.InteractiveFeatures.ViewerPreferences.EnforceableSetting] = []
        ) {
            self.hideToolbar = hideToolbar
            self.hideMenubar = hideMenubar
            self.hideWindowUI = hideWindowUI
            self.fitWindow = fitWindow
            self.centerWindow = centerWindow
            self.displayDocTitle = displayDocTitle
            self.nonFullScreenPageMode = nonFullScreenPageMode
            self.direction = direction
            self.view = view
            self.print = print
            self.enforce = enforce
        }
    }
}

extension ISO.`32000`.`2`.Viewer {

    public static let `default` = Self()
}
