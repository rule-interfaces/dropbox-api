import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamEncryptionKeyDeleteKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamEncryptionKeyDeleteKey
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyDeleteKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDeleteKey = "team_encryption_key_delete_key"
    }
}
