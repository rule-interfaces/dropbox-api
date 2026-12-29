import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails.Tag

        public init() {
            self.tag = .teamEncryptionKeyDeactivateKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyDeactivateKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDeactivateKeyDetails = "team_encryption_key_deactivate_key_details"
    }
}
