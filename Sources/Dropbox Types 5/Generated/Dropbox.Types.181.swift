import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultUserMigrationFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultUserMigrationFailed.Tag
        public var userMigrationFailed: String?

        public init(userMigrationFailed: String? = nil) {
            self.userMigrationFailed = userMigrationFailed
            self.tag = .userMigrationFailed
        }

        private init(tag: Dropbox.TeamMemberAddResultUserMigrationFailed.Tag, userMigrationFailed: String?) {
            self.tag = tag
            self.userMigrationFailed = userMigrationFailed
        }
    }
}

extension Dropbox.TeamMemberAddResultUserMigrationFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultUserMigrationFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userMigrationFailed = "user_migration_failed"
    }
}
