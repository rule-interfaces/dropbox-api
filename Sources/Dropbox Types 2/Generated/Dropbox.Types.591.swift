import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAccountCaptureMigrateAccount: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .accountCaptureMigrateAccount
        }

        private init(tag: Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAccountCaptureMigrateAccount {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureMigrateAccount = "account_capture_migrate_account"
    }
}
