import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAccountLockOrUnlockedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails.Tag
        public var newValue: Dropbox.TeamLogAccountState
        public var previousValue: Dropbox.TeamLogAccountState

        public init(newValue: Dropbox.TeamLogAccountState, previousValue: Dropbox.TeamLogAccountState) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .accountLockOrUnlockedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails.Tag, newValue: Dropbox.TeamLogAccountState, previousValue: Dropbox.TeamLogAccountState) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAccountLockOrUnlockedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountLockOrUnlockedDetails = "account_lock_or_unlocked_details"
    }
}
