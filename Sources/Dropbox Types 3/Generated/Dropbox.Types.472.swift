import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileEdit.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileEdit
        }

        private init(tag: Dropbox.TeamLogEventTypeFileEdit.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileEdit = "file_edit"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileGetCopyReference: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileGetCopyReference.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileGetCopyReference
        }

        private init(tag: Dropbox.TeamLogEventTypeFileGetCopyReference.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileGetCopyReference.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileGetCopyReference {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileGetCopyReference = "file_get_copy_reference"
    }
}
