import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignTemplateCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails.Tag
        public var accessLevel: String
        public var fileName: String

        public init(accessLevel: String, fileName: String) {
            self.accessLevel = accessLevel
            self.fileName = fileName
            self.tag = .signTemplateCreatedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails.Tag, accessLevel: String, fileName: String) {
            self.tag = tag
            self.accessLevel = accessLevel
            self.fileName = fileName
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignTemplateCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateCreatedDetails = "sign_template_created_details"
    }
}
