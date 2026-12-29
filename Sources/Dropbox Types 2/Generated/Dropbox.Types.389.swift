import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocRequestAccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails.Tag
        public var eventUuid: String

        public init(eventUuid: String) {
            self.eventUuid = eventUuid
            self.tag = .paperDocRequestAccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails.Tag, eventUuid: String) {
            self.tag = tag
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocRequestAccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocRequestAccessDetails = "paper_doc_request_access_details"
    }
}
