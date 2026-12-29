import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashDeletedCommentFromStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack.Tag

        public init() {
            self.tag = .dashDeletedCommentFromStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashDeletedCommentFromStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashDeletedCommentFromStack = "dash_deleted_comment_from_stack"
    }
}
