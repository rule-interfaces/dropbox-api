import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderRemovePageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderRemovePageDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String

        public init(binderItemName: String, docTitle: String, eventUuid: String) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.tag = .binderRemovePageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderRemovePageDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderRemovePageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderRemovePageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemovePageDetails = "binder_remove_page_details"
    }
}
