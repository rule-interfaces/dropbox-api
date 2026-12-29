import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashEditedCommentInStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashEditedCommentInStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashEditedCommentInStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashEditedCommentInStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashEditedCommentInStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashEditedCommentInStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashEditedCommentInStack = "dash_edited_comment_in_stack"
    }
}
