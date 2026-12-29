import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCreateFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCreateFolder.Tag

        public init() {
            self.tag = .createFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCreateFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCreateFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCreateFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createFolder = "create_folder"
    }
}
