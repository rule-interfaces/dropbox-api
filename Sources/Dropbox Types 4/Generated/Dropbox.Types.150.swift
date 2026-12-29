import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentRemoveMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentRemoveMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentRemoveMember
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentRemoveMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentRemoveMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentRemoveMember = "shared_content_remove_member"
    }
}
