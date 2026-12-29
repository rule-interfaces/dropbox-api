import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgContentDeletionProtectionChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy.Tag

        public init() {
            self.tag = .contentDeletionProtectionChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgContentDeletionProtectionChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentDeletionProtectionChangePolicy = "content_deletion_protection_change_policy"
    }
}
