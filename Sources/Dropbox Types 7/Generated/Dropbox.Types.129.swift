import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashRemovedLinkFromStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails.Tag
        public var stackItemLink: String
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackItemLink: String, stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackItemLink = stackItemLink
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashRemovedLinkFromStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails.Tag, stackItemLink: String, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackItemLink = stackItemLink
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashRemovedLinkFromStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashRemovedLinkFromStackDetails = "dash_removed_link_from_stack_details"
    }
}
