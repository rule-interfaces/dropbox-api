import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderChangeLinkPolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderChangeLinkPolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderChangeLinkPolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderChangeLinkPolicy = "shared_folder_change_link_policy"
    }
}
