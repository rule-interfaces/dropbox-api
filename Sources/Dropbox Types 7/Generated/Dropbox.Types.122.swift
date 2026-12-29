import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashDeletedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashDeletedStackDetails.Tag
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashDeletedStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashDeletedStackDetails.Tag, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashDeletedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashDeletedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashDeletedStackDetails = "dash_deleted_stack_details"
    }
}
