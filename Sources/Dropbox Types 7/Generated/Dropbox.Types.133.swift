import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashUnarchivedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails.Tag
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashUnarchivedStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails.Tag, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashUnarchivedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashUnarchivedStackDetails = "dash_unarchived_stack_details"
    }
}
