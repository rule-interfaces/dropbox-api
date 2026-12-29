import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAllowDownloadEnabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails.Tag

        public init() {
            self.tag = .allowDownloadEnabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAllowDownloadEnabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowDownloadEnabledDetails = "allow_download_enabled_details"
    }
}
