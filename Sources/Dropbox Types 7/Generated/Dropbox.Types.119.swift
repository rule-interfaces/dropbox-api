import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashClonedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashClonedStackDetails.Tag
        public var actorEmail: String
        public var newClonedStackName: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(actorEmail: String, newClonedStackName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.actorEmail = actorEmail
            self.newClonedStackName = newClonedStackName
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashClonedStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashClonedStackDetails.Tag, actorEmail: String, newClonedStackName: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.actorEmail = actorEmail
            self.newClonedStackName = newClonedStackName
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashClonedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashClonedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashClonedStackDetails = "dash_cloned_stack_details"
    }
}
