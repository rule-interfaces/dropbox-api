import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentAddMember: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentAddMember.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentAddMember
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentAddMember.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentAddMember.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentAddMember {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentAddMember = "shared_content_add_member"
    }
}
