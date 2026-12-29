import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDashAddedCommentToStack: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDashAddedCommentToStack.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dashAddedCommentToStack
        }

        private init(tag: Dropbox.TeamLogEventTypeDashAddedCommentToStack.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDashAddedCommentToStack.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDashAddedCommentToStack {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedCommentToStack = "dash_added_comment_to_stack"
    }
}
