import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRequestsPolicyAutoAccept: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRequestsPolicyAutoAccept.Tag

        public init() {
            self.tag = .autoAccept
        }

        private init(tag: Dropbox.TeamLogMemberRequestsPolicyAutoAccept.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRequestsPolicyAutoAccept.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRequestsPolicyAutoAccept {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoAccept = "auto_accept"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRequestsPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRequestsPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogMemberRequestsPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRequestsPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRequestsPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
