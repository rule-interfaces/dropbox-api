import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeContentDeletionProtectionChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .contentDeletionProtectionChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeContentDeletionProtectionChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentDeletionProtectionChangePolicy = "content_deletion_protection_change_policy"
    }
}
