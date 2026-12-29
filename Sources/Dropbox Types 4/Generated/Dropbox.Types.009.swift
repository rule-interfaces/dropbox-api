import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamEncryptionKeyEnableKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamEncryptionKeyEnableKey
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyEnableKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyEnableKey = "team_encryption_key_enable_key"
    }
}
