import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberPolicyTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberPolicyTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.SharingMemberPolicyTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberPolicyTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberPolicyTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingMemberPolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberPolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.SharingMemberPolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingMemberPolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberPolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}
