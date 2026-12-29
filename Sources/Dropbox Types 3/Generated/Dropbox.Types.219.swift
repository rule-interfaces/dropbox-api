import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedNoteOpened: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedNoteOpened.Tag

        public init() {
            self.tag = .sharedNoteOpened
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedNoteOpened.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedNoteOpened.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedNoteOpened {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedNoteOpened = "shared_note_opened"
    }
}
