import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails.Tag
        public var stackName: String
        public var stackType: Dropbox.TeamLogDashStackType?

        public init(stackName: String, stackType: Dropbox.TeamLogDashStackType? = nil) {
            self.stackName = stackName
            self.stackType = stackType
            self.tag = .dashChangedAudienceOfSharedLinkToStackDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails.Tag, stackName: String, stackType: Dropbox.TeamLogDashStackType?) {
            self.tag = tag
            self.stackName = stackName
            self.stackType = stackType
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashChangedAudienceOfSharedLinkToStackDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashChangedAudienceOfSharedLinkToStackDetails = "dash_changed_audience_of_shared_link_to_stack_details"
    }
}
