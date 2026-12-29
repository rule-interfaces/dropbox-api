import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocChangeMemberRoleDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails.Tag
        public var accessType: Dropbox.TeamLogPaperAccessType
        public var eventUuid: String

        public init(accessType: Dropbox.TeamLogPaperAccessType, eventUuid: String) {
            self.accessType = accessType
            self.eventUuid = eventUuid
            self.tag = .paperDocChangeMemberRoleDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails.Tag, accessType: Dropbox.TeamLogPaperAccessType, eventUuid: String) {
            self.tag = tag
            self.accessType = accessType
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocChangeMemberRoleDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocChangeMemberRoleDetails = "paper_doc_change_member_role_details"
    }
}
