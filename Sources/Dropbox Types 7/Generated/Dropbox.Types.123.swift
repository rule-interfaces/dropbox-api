import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashEditedCommentInStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails.Tag
        public var commentText: String
        public var stackItemName: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(commentText: String, stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.commentText = commentText
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashEditedCommentInStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails.Tag, commentText: String, stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.commentText = commentText
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashEditedCommentInStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashEditedCommentInStackDetails = "dash_edited_comment_in_stack_details"
    }
}
