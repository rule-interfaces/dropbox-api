import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashOpenedStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashOpenedStackDetails.Tag
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashOpenedStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashOpenedStackDetails.Tag, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashOpenedStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashOpenedStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashOpenedStackDetails = "dash_opened_stack_details"
    }
}
