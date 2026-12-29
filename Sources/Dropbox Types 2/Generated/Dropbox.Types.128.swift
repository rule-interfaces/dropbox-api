import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgFileRestore: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgFileRestore.Tag

        public init() {
            self.tag = .fileRestore
        }

        private init(tag: Dropbox.TeamLogEventTypeArgFileRestore.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgFileRestore.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgFileRestore {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRestore = "file_restore"
    }
}
