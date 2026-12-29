import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeApplyNamingConvention: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeApplyNamingConvention.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .applyNamingConvention
        }

        private init(tag: Dropbox.TeamLogEventTypeApplyNamingConvention.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeApplyNamingConvention.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeApplyNamingConvention {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applyNamingConvention = "apply_naming_convention"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountLockOrUnlocked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountLockOrUnlocked.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountLockOrUnlocked
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountLockOrUnlocked.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountLockOrUnlocked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountLockOrUnlocked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountLockOrUnlocked = "account_lock_or_unlocked"
    }
}
