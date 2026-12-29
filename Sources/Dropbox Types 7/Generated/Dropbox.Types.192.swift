import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubSharedLinkRevokedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails.Tag
        public var targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType
        public var project: Dropbox.TeamLogMediaHubProjectLogInfo?

        public init(targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType, project: Dropbox.TeamLogMediaHubProjectLogInfo? = nil) {
            self.targetType = targetType
            self.project = project
            self.tag = .mediaHubSharedLinkRevokedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails.Tag, targetType: Dropbox.TeamLogMediaHubSharedLinkTargetType, project: Dropbox.TeamLogMediaHubProjectLogInfo?) {
            self.tag = tag
            self.targetType = targetType
            self.project = project
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubSharedLinkRevokedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkRevokedDetails = "media_hub_shared_link_revoked_details"
    }
}
