import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails.Tag
        public var keyManagementType: String

        public init(keyManagementType: String) {
            self.keyManagementType = keyManagementType
            self.tag = .teamEncryptionKeyActivateKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails.Tag, keyManagementType: String) {
            self.tag = tag
            self.keyManagementType = keyManagementType
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyActivateKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyActivateKeyDetails = "team_encryption_key_activate_key_details"
    }
}
