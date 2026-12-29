import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers.Tag

        public init() {
            self.tag = .directoryRestrictionsRemoveMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDirectoryRestrictionsRemoveMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryRestrictionsRemoveMembers = "directory_restrictions_remove_members"
    }
}
