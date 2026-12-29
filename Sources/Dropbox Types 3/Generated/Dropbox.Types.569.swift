import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDirectoryRestrictionsAddMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .directoryRestrictionsAddMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDirectoryRestrictionsAddMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryRestrictionsAddMembers = "directory_restrictions_add_members"
    }
}
