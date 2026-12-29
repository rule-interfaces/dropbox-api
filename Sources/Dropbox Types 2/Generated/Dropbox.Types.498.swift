import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharedNoteOpenedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails.Tag

        public init() {
            self.tag = .sharedNoteOpenedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharedNoteOpenedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedNoteOpenedDetails = "shared_note_opened_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShmodelGroupShareDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShmodelGroupShareDetails.Tag

        public init() {
            self.tag = .shmodelGroupShareDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShmodelGroupShareDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsShmodelGroupShareDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShmodelGroupShareDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shmodelGroupShareDetails = "shmodel_group_share_details"
    }
}
