import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFilePreview: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFilePreview.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .filePreview
        }

        private init(tag: Dropbox.TeamLogEventTypeFilePreview.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFilePreview.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFilePreview {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePreview = "file_preview"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRename: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRename.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRename
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRename.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRename.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRename {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRename = "file_rename"
    }
}
