import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails.Tag

        public init() {
            self.tag = .teamEncryptionKeyCancelKeyDeletionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyCancelKeyDeletionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyCancelKeyDeletionDetails = "team_encryption_key_cancel_key_deletion_details"
    }
}
