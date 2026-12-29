import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyEnableKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey.Tag

        public init() {
            self.tag = .teamEncryptionKeyEnableKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyEnableKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyEnableKey = "team_encryption_key_enable_key"
    }
}
