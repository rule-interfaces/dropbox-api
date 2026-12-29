import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails.Tag

        public init() {
            self.tag = .sendAndTrackRemovedFileAndAssociatedLinksDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSendAndTrackRemovedFileAndAssociatedLinksDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendAndTrackRemovedFileAndAssociatedLinksDetails = "send_and_track_removed_file_and_associated_links_details"
    }
}
