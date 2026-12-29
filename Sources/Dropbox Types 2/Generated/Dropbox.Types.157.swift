import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAccountLockOrUnlocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked.Tag

        public init() {
            self.tag = .accountLockOrUnlocked
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAccountLockOrUnlocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountLockOrUnlocked = "account_lock_or_unlocked"
    }
}
