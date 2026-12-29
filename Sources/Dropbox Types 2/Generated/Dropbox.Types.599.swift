import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAllowDownloadEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAllowDownloadEnabled.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .allowDownloadEnabled
        }

        private init(tag: Dropbox.TeamLogEventTypeAllowDownloadEnabled.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAllowDownloadEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAllowDownloadEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowDownloadEnabled = "allow_download_enabled"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeAppleLoginChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeAppleLoginChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .appleLoginChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeAppleLoginChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeAppleLoginChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeAppleLoginChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appleLoginChangePolicy = "apple_login_change_policy"
    }
}
