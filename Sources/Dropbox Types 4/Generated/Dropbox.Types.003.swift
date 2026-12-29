import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamEncryptionKeyActivateKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamEncryptionKeyActivateKey
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyActivateKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyActivateKey = "team_encryption_key_activate_key"
    }
}
