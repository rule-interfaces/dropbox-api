import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sendAndTrackRemovedFileAndAssociatedLinks
        }

        private init(tag: Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSendAndTrackRemovedFileAndAssociatedLinks {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackRemovedFileAndAssociatedLinks = "send_and_track_removed_file_and_associated_links"
    }
}
