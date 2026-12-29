import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDropboxPasswordsPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDropboxPasswordsPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogDropboxPasswordsPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDropboxPasswordsPolicyEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDropboxPasswordsPolicyEnabled.Tag

        public init() {
            self.tag = .enabled
        }

        private init(tag: Dropbox.TeamLogDropboxPasswordsPolicyEnabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
