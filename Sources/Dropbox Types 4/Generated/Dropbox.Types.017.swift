import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeUndoOrganizeFolderWithTidy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .undoOrganizeFolderWithTidy
        }

        private init(tag: Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeUndoOrganizeFolderWithTidy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undoOrganizeFolderWithTidy = "undo_organize_folder_with_tidy"
    }
}
