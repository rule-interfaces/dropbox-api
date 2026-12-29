import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkVisibilityNoOne: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkVisibilityNoOne.Tag

        public init() {
            self.tag = .noOne
        }

        private init(tag: Dropbox.TeamLogSharedLinkVisibilityNoOne.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkVisibilityNoOne.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkVisibilityNoOne {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noOne = "no_one"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkVisibilityPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkVisibilityPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.TeamLogSharedLinkVisibilityPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkVisibilityPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkVisibilityPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}
