import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderDeclineInvitationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails.Tag

        public init() {
            self.tag = .sharedFolderDeclineInvitationDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderDeclineInvitationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderDeclineInvitationDetails = "shared_folder_decline_invitation_details"
    }
}
