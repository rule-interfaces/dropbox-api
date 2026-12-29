import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFilePermanentlyDelete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFilePermanentlyDelete.Tag

        public init() {
            self.tag = .filePermanentlyDelete
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFilePermanentlyDelete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFilePermanentlyDelete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFilePermanentlyDelete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case filePermanentlyDelete = "file_permanently_delete"
    }
}
