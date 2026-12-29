import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.SharingResolvedVisibilityPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingResolvedVisibilityTeamAndPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingResolvedVisibilityTeamAndPassword.Tag

        public init() {
            self.tag = .teamAndPassword
        }

        private init(tag: Dropbox.SharingResolvedVisibilityTeamAndPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingResolvedVisibilityTeamAndPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingResolvedVisibilityTeamAndPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndPassword = "team_and_password"
    }
}
