import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderCreate: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderCreate.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderCreate
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderCreate.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderCreate.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderCreate {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderCreate = "shared_folder_create"
    }
}
