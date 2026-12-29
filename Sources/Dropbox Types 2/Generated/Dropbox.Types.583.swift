import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMissingDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMissingDetails.Tag
        public var sourceEventFields: String?

        public init(sourceEventFields: String? = nil) {
            self.sourceEventFields = sourceEventFields
            self.tag = .missingDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMissingDetails.Tag, sourceEventFields: String?) {
            self.tag = tag
            self.sourceEventFields = sourceEventFields
        }
    }
}

extension Dropbox.TeamLogEventDetailsMissingDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMissingDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case missingDetails = "missing_details"
    }
}
