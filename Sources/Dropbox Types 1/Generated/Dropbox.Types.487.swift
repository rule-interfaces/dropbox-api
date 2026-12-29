import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAlphaResolvedVisibilityTeamAndPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword.Tag

        public init() {
            self.tag = .teamAndPassword
        }

        private init(tag: Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingAlphaResolvedVisibilityTeamAndPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndPassword = "team_and_password"
    }
}
