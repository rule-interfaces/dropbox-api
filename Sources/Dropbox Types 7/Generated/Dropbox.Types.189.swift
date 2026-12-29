import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMediaHubSharedLinkAudience
        public var previousValue: Dropbox.TeamLogMediaHubSharedLinkAudience
        public var targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(
            newValue: Dropbox.TeamLogMediaHubSharedLinkAudience,
            previousValue: Dropbox.TeamLogMediaHubSharedLinkAudience,
            targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType,
            project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil
        ) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.targetType = targetType
            self.project = project
            self.tag = .mediaHubSharedLinkAudienceChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails.Tag,
            newValue: Dropbox.TeamLogMediaHubSharedLinkAudience,
            previousValue: Dropbox.TeamLogMediaHubSharedLinkAudience,
            targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType,
            project: Dropbox.TeamLogMediaHubProjectLogInfo?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
            self.targetType = targetType
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkAudienceChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkAudienceChangedDetails = "media_hub_shared_link_audience_changed_details"
    }
}
