import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails.Tag

        public init() {
            self.tag = .teamEncryptionKeyEnableKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamEncryptionKeyEnableKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyEnableKeyDetails = "team_encryption_key_enable_key_details"
    }
}
