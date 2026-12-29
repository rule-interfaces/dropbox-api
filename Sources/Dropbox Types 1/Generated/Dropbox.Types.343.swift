import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderRemoveSectionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String

        public init(binderItemName: String, docTitle: String, eventUuid: String) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.tag = .binderRemoveSectionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderRemoveSectionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRemoveSectionDetails = "binder_remove_section_details"
    }
}
