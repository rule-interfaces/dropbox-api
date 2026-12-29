import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocViewDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocViewDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .paperDocViewDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocViewDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocViewDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocViewDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocViewDetails = "paper_doc_view_details"
    }
}
