import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashFirstLaunchedExtensionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails.Tag
        public var browserName: String

        public init(browserName: String) {
            self.browserName = browserName
            self.tag = .dashFirstLaunchedExtensionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails.Tag, browserName: String) {
            self.tag = tag
            self.browserName = browserName
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedExtensionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedExtensionDetails = "dash_first_launched_extension_details"
    }
}
