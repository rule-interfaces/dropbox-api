import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsBinderRenameSectionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsBinderRenameSectionDetails.Tag
        public var binderItemName: String
        public var docTitle: String
        public var eventUuid: String
        public var previousBinderItemName: String?

        public init(binderItemName: String, docTitle: String, eventUuid: String, previousBinderItemName: String? = nil) {
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.previousBinderItemName = previousBinderItemName
            self.tag = .binderRenameSectionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsBinderRenameSectionDetails.Tag, binderItemName: String, docTitle: String, eventUuid: String, previousBinderItemName: String?) {
            self.tag = tag
            self.binderItemName = binderItemName
            self.docTitle = docTitle
            self.eventUuid = eventUuid
            self.previousBinderItemName = previousBinderItemName
        }
    }
}

extension Dropbox.TeamLogEventDetailsBinderRenameSectionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsBinderRenameSectionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binderRenameSectionDetails = "binder_rename_section_details"
    }
}
