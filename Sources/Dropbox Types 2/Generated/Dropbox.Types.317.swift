import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileGetCopyReferenceDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails.Tag

        public init() {
            self.tag = .fileGetCopyReferenceDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileGetCopyReferenceDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileGetCopyReferenceDetails = "file_get_copy_reference_details"
    }
}
