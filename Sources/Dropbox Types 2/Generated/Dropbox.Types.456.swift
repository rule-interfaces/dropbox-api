import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsOpenNoteSharedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsOpenNoteSharedDetails.Tag

        public init() {
            self.tag = .openNoteSharedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsOpenNoteSharedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsOpenNoteSharedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsOpenNoteSharedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openNoteSharedDetails = "open_note_shared_details"
    }
}
