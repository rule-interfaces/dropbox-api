import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedFolderTransferMembershipDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails.Tag
        public var newMemberAccountId: String
        public var previousMemberAccountId: String
        public var sharedContentAccessLevel: Dropbox.SharingAccessLevel

        public init(newMemberAccountId: String, previousMemberAccountId: String, sharedContentAccessLevel: Dropbox.SharingAccessLevel) {
            self.newMemberAccountId = newMemberAccountId
            self.previousMemberAccountId = previousMemberAccountId
            self.sharedContentAccessLevel = sharedContentAccessLevel
            self.tag = .sharedFolderTransferMembershipDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails.Tag,
            newMemberAccountId: String,
            previousMemberAccountId: String,
            sharedContentAccessLevel: Dropbox.SharingAccessLevel
        ) {
            self.tag = tag
            self.newMemberAccountId = newMemberAccountId
            self.previousMemberAccountId = previousMemberAccountId
            self.sharedContentAccessLevel = sharedContentAccessLevel
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedFolderTransferMembershipDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderTransferMembershipDetails = "shared_folder_transfer_membership_details"
    }
}
