import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgAccountCaptureMigrateAccount: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount.Tag

        public init() {
            self.tag = .accountCaptureMigrateAccount
        }

        private init(tag: Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgAccountCaptureMigrateAccount {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountCaptureMigrateAccount = "account_capture_migrate_account"
    }
}
