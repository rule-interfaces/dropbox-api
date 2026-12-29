import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails.Tag

        public init() {
            self.tag = .teamEncryptionKeyRotateKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyRotateKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyRotateKeyDetails = "team_encryption_key_rotate_key_details"
    }
}
