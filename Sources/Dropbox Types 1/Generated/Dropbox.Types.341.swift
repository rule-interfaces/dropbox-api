import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderAddSectionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderAddSectionDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String

        public init(binderItemName: String, docTitle: String, eventUuid: String) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.tag = .binderAddSectionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderAddSectionDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderAddSectionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderAddSectionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderAddSectionDetails = "binder_add_section_details"
    }
}
