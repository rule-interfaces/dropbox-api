import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingMemberPolicyAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingMemberPolicyAllow.Tag

        public init() {
            self.tag = .allow
        }

        private init(tag: Dropbox.TeamLogSharingMemberPolicyAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingMemberPolicyAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingMemberPolicyAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingMemberPolicyForbid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingMemberPolicyForbid.Tag

        public init() {
            self.tag = .forbid
        }

        private init(tag: Dropbox.TeamLogSharingMemberPolicyForbid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingMemberPolicyForbid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingMemberPolicyForbid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forbid
    }
}
