import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderReorderPageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderReorderPageDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String

        public init(binderItemName: String, docTitle: String, eventUuid: String) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.tag = .binderReorderPageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderReorderPageDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderReorderPageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderReorderPageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderReorderPageDetails = "binder_reorder_page_details"
    }
}
