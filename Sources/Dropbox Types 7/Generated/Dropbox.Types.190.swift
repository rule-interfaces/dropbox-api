import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubSharedLinkCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails.Tag
        public var audience: Dropbox.TeamLogMediaHubSharedLinkAudience
        public var targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(audience: Dropbox.TeamLogMediaHubSharedLinkAudience, targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType, project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil) {
            self.audience = audience
            self.targetType = targetType
            self.project = project
            self.tag = .mediaHubSharedLinkCreatedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails.Tag,
            audience: Dropbox.TeamLogMediaHubSharedLinkAudience,
            targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType,
            project: Dropbox.TeamLogMediaHubProjectLogInfo?
        ) {
            self.tag = tag
            self.audience = audience
            self.targetType = targetType
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkCreatedDetails = "media_hub_shared_link_created_details"
    }
}
