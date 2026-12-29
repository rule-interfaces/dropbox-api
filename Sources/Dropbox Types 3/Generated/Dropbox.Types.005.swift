import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyCreateKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey.Tag

        public init() {
            self.tag = .teamEncryptionKeyCreateKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCreateKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyCreateKey = "team_encryption_key_create_key"
    }
}
