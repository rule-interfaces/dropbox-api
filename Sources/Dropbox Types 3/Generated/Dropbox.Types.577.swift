import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestsChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestsChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsChangePolicy = "file_requests_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileRequestsEmailsEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileRequestsEmailsEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileRequestsEmailsEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestsEmailsEnabled = "file_requests_emails_enabled"
    }
}
