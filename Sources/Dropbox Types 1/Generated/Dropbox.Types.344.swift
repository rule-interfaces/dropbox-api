import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderRenamePageDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderRenamePageDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String
        public var previousBinderItemName: String?

        public init(binderItemName: String, docTitle: String, eventUuid: String, previousBinderItemName: String? = nil) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.previousBinderItemName = previousBinderItemName
            self.tag = .binderRenamePageDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderRenamePageDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String, previousBinderItemName: String?) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.previousBinderItemName = previousBinderItemName
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderRenamePageDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderRenamePageDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRenamePageDetails = "binder_rename_page_details"
    }
}
