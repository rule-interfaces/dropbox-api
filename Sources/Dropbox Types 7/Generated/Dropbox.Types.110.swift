import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAddedCommentToStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails.Tag
        public var commentText: String
        public var stackItemName: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(commentText: String, stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.commentText = commentText
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashAddedCommentToStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails.Tag, commentText: String, stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.commentText = commentText
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAddedCommentToStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedCommentToStackDetails = "dash_added_comment_to_stack_details"
    }
}
