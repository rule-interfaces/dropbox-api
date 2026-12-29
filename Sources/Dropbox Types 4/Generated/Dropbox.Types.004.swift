import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamEncryptionKeyCancelKeyDeletion
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamEncryptionKeyCancelKeyDeletion {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyCancelKeyDeletion = "team_encryption_key_cancel_key_deletion"
    }
}
