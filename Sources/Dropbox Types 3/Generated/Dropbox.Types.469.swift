import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeCreateFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeCreateFolder.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .createFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeCreateFolder.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeCreateFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeCreateFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFolder = "create_folder"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileAdd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileAdd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileAdd
        }

        private init(tag: Dropbox.TeamLogEventTypeFileAdd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileAdd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileAdd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileAdd = "file_add"
    }
}
