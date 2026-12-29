import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderAddPageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderAddPageDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String

        public init(binderItemName: String, docTitle: String, eventUuid: String) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.tag = .binderAddPageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderAddPageDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderAddPageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderAddPageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddPageDetails = "binder_add_page_details"
    }
}
