import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAllowDownloadDisabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails.Tag

        public init() {
            self.tag = .allowDownloadDisabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAllowDownloadDisabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowDownloadDisabledDetails = "allow_download_disabled_details"
    }
}
