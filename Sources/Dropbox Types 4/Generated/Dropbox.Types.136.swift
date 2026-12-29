import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeDownloadsPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeDownloadsPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeDownloadsPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeDownloadsPolicy = "shared_content_change_downloads_policy"
    }
}
