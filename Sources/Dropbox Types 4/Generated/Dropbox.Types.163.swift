import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedFolderNest: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedFolderNest.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedFolderNest
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedFolderNest.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedFolderNest.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedFolderNest {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedFolderNest = "shared_folder_nest"
    }
}
