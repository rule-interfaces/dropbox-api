import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgUndoOrganizeFolderWithTidy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy.Tag

        public init() {
            self.tag = .undoOrganizeFolderWithTidy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgUndoOrganizeFolderWithTidy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undoOrganizeFolderWithTidy = "undo_organize_folder_with_tidy"
    }
}
