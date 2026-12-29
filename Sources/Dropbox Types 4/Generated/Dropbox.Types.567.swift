import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTfaConfigurationEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTfaConfigurationEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogTfaConfigurationEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTfaConfigurationEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTfaConfigurationEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTfaConfigurationSms: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTfaConfigurationSms.Tag

        public init() {
            self.tag = .sms
        }

        private init(tag: Dropbox.TeamLogTfaConfigurationSms.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTfaConfigurationSms.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTfaConfigurationSms {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sms
    }
}
