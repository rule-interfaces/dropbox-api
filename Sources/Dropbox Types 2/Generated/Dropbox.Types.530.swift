import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignTemplateSharedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignTemplateSharedDetails.Tag
        public var accessLevel: String
        public var fileName: String

        public init(accessLevel: String, fileName: String) {
            self.accessLevel = accessLevel
            self.fileName = fileName
            self.tag = .signTemplateSharedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSignTemplateSharedDetails.Tag, accessLevel: String, fileName: String) {
            self.tag = tag
            self.accessLevel = accessLevel
            self.fileName = fileName
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignTemplateSharedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignTemplateSharedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateSharedDetails = "sign_template_shared_details"
    }
}
