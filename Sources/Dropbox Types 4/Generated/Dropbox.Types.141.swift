import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeMemberRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeMemberRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeMemberRole
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeMemberRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeMemberRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeMemberRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeMemberRole = "shared_content_change_member_role"
    }
}
