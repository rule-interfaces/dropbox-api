import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDashEditedCommentInStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDashEditedCommentInStack.Tag

        public init() {
            self.tag = .dashEditedCommentInStack
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDashEditedCommentInStack.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDashEditedCommentInStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDashEditedCommentInStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashEditedCommentInStack = "dash_edited_comment_in_stack"
    }
}
