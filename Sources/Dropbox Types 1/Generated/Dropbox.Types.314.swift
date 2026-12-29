import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashFirstLaunchedDesktopDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails.Tag
        public var osName: String

        public init(osName: String) {
            self.osName = osName
            self.tag = .dashFirstLaunchedDesktopDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails.Tag, osName: String) {
            self.tag = tag
            self.osName = osName
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashFirstLaunchedDesktopDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashFirstLaunchedDesktopDetails = "dash_first_launched_desktop_details"
    }
}
