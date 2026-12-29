import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails.Tag
        public var browserName: String

        public init(browserName: String) {
            self.browserName = browserName
            self.tag = .dashFirstLaunchedWebStartPageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails.Tag, browserName: String) {
            self.tag = tag
            self.browserName = browserName
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedWebStartPageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedWebStartPageDetails = "dash_first_launched_web_start_page_details"
    }
}
