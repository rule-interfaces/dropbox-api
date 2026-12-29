import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogShowcaseExternalSharingPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogShowcaseExternalSharingPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogShowcaseExternalSharingPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogShowcaseExternalSharingPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogShowcaseExternalSharingPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSignExternalSharingPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSignExternalSharingPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogSignExternalSharingPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSignExternalSharingPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSignExternalSharingPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
