import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAiThirdPartySharingDropboxBasePolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAiThirdPartySharingDropboxBasePolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAppleLoginPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAppleLoginPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogAppleLoginPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAppleLoginPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAppleLoginPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
