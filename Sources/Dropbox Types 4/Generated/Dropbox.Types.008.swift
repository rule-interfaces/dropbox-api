import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamEncryptionKeyDisableKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamEncryptionKeyDisableKey
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyDisableKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDisableKey = "team_encryption_key_disable_key"
    }
}
