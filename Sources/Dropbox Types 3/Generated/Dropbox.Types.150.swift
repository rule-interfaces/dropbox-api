import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks.Tag

        public init() {
            self.tag = .sendAndTrackRemovedFileAndAssociatedLinks
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSendAndTrackRemovedFileAndAssociatedLinks {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackRemovedFileAndAssociatedLinks = "send_and_track_removed_file_and_associated_links"
    }
}
