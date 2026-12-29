import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .aiThirdPartySharingDropboxBasePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAiThirdPartySharingDropboxBasePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aiThirdPartySharingDropboxBasePolicyChanged = "ai_third_party_sharing_dropbox_base_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAllowDownloadDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAllowDownloadDisabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .allowDownloadDisabled
        }

        private init(tag: Dropbox.TeamLogEventTypeAllowDownloadDisabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAllowDownloadDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAllowDownloadDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowDownloadDisabled = "allow_download_disabled"
    }
}
