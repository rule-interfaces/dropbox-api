import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgRewindFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgRewindFolder.Tag

        public init() {
            self.tag = .rewindFolder
        }

        private init(tag: Dropbox.TeamLogEventTypeArgRewindFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgRewindFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgRewindFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rewindFolder = "rewind_folder"
    }
}
