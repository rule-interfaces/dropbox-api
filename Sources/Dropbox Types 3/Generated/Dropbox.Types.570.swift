import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDirectoryRestrictionsRemoveMembers: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .directoryRestrictionsRemoveMembers
        }

        private init(tag: Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDirectoryRestrictionsRemoveMembers {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryRestrictionsRemoveMembers = "directory_restrictions_remove_members"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDropboxPasswordsPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dropboxPasswordsPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDropboxPasswordsPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxPasswordsPolicyChanged = "dropbox_passwords_policy_changed"
    }
}
