import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashAddedLinkToStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails.Tag
        public var stackItemLink: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackItemLink: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackItemLink = stackItemLink
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashAddedLinkToStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails.Tag, stackItemLink: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackItemLink = stackItemLink
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashAddedLinkToStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashAddedLinkToStackDetails = "dash_added_link_to_stack_details"
    }
}
