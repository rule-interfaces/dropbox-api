import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashDeletedCommentFromStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails.Tag
        public var stackItemName: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashDeletedCommentFromStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails.Tag, stackItemName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackItemName = stackItemName
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashDeletedCommentFromStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashDeletedCommentFromStackDetails = "dash_deleted_comment_from_stack_details"
    }
}
