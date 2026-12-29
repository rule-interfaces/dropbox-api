import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoRemoveCertDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoRemoveCertDetails.Tag

        public init() {
            self.tag = .ssoRemoveCertDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoRemoveCertDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveCertDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveCertDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveCertDetails = "sso_remove_cert_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoRemoveLoginUrlDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails.Tag
        public var previousValue: String

        public init(previousValue: String) {
            self.previousValue = previousValue
            self.tag = .ssoRemoveLoginUrlDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails.Tag, previousValue: String) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveLoginUrlDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLoginUrlDetails = "sso_remove_login_url_details"
    }
}
