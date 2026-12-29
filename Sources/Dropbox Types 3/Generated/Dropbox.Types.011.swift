import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion.Tag

        public init() {
            self.tag = .teamEncryptionKeyScheduleKeyDeletion
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyScheduleKeyDeletion {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyScheduleKeyDeletion = "team_encryption_key_schedule_key_deletion"
    }
}
