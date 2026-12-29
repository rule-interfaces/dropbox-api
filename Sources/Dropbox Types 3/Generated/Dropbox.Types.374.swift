import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileResolveComment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileResolveComment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileResolveComment
        }

        private init(tag: Dropbox.TeamLogEventTypeFileResolveComment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileResolveComment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileResolveComment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileResolveComment = "file_resolve_comment"
    }
}
