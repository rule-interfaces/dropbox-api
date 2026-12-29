import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultUserMigrationFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultUserMigrationFailed.Tag
        public var userMigrationFailed: String?

        public init(userMigrationFailed: String? = nil) {
            self.userMigrationFailed = userMigrationFailed
            self.tag = .userMigrationFailed
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultUserMigrationFailed.Tag, userMigrationFailed: String?) {
            self.tag = tag
            self.userMigrationFailed = userMigrationFailed
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultUserMigrationFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultUserMigrationFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userMigrationFailed = "user_migration_failed"
    }
}
