import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPassword.Tag

        public init() {
            self.tag = .password
        }

        private init(tag: Dropbox.SharingVisibilityPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityTeamAndPassword: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityTeamAndPassword.Tag

        public init() {
            self.tag = .teamAndPassword
        }

        private init(tag: Dropbox.SharingVisibilityTeamAndPassword.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityTeamAndPassword.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityTeamAndPassword {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndPassword = "team_and_password"
    }
}
