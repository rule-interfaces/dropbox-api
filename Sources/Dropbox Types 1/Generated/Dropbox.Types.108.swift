import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkPolicyAnyone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkPolicyAnyone.Tag

        public init() {
            self.tag = .anyone
        }

        private init(tag: Dropbox.SharingSharedLinkPolicyAnyone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkPolicyAnyone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkPolicyAnyone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anyone
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkPolicyTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkPolicyTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.SharingSharedLinkPolicyTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharedLinkPolicyTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkPolicyTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
