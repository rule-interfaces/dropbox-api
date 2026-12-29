import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsUndoNamingConventionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsUndoNamingConventionDetails.Tag

        public init() {
            self.tag = .undoNamingConventionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsUndoNamingConventionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsUndoNamingConventionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsUndoNamingConventionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undoNamingConventionDetails = "undo_naming_convention_details"
    }
}
