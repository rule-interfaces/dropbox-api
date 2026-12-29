import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmRemoveExceptionDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails.Tag

        public init() {
            self.tag = .emmRemoveExceptionDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmRemoveExceptionDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmRemoveExceptionDetails = "emm_remove_exception_details"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestsEmailsEnabledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails.Tag

        public init() {
            self.tag = .fileRequestsEmailsEnabledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestsEmailsEnabledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsEmailsEnabledDetails = "file_requests_emails_enabled_details"
    }
}
