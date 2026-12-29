import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentDownload: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentDownload.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentDownload
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentDownload.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentDownload.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentDownload {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentDownload = "shared_content_download"
    }
}
