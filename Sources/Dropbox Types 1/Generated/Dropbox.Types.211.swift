import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudienceNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.SharingLinkAudienceNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudienceNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudienceNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudiencePassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingLinkAudiencePassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.SharingLinkAudiencePassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingLinkAudiencePassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingLinkAudiencePassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}
