import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails.Tag
        public var eventUuid: String
        public var newPermissionLevel: String
        public var previousPermissionLevel: String

        public init(eventUuid: String, newPermissionLevel: String, previousPermissionLevel: String) {
            self.eventUuid = eventUuid
            self.newPermissionLevel = newPermissionLevel
            self.previousPermissionLevel = previousPermissionLevel
            self.tag = .paperPublishedLinkChangePermissionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails.Tag, eventUuid: String, newPermissionLevel: String, previousPermissionLevel: String) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.newPermissionLevel = newPermissionLevel
            self.previousPermissionLevel = previousPermissionLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperPublishedLinkChangePermissionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperPublishedLinkChangePermissionDetails = "paper_published_link_change_permission_details"
    }
}
