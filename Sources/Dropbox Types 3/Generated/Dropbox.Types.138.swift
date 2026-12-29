import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgOpenNoteShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgOpenNoteShared.Tag

        public init() {
            self.tag = .openNoteShared
        }

        private init(tag: Dropbox.TeamLogEventTypeArgOpenNoteShared.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgOpenNoteShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgOpenNoteShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openNoteShared = "open_note_shared"
    }
}
