import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAllowDownloadDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAllowDownloadDisabled.Tag

        public init() {
            self.tag = .allowDownloadDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAllowDownloadDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAllowDownloadDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAllowDownloadDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowDownloadDisabled = "allow_download_disabled"
    }
}
