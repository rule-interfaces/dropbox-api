import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashDeletedCommentFromStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashDeletedCommentFromStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashDeletedCommentFromStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashDeletedCommentFromStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashDeletedCommentFromStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashDeletedCommentFromStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashDeletedCommentFromStack = "dash_deleted_comment_from_stack"
    }
}
