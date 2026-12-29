import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDeviceUnlinkPolicyRemove: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDeviceUnlinkPolicyRemove.Tag

        public init() {
            self.tag = .remove
        }

        private init(tag: Dropbox.TeamLogDeviceUnlinkPolicyRemove.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDeviceUnlinkPolicyRemove.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDeviceUnlinkPolicyRemove {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case remove
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDropboxPasswordsPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDropboxPasswordsPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamLogDropboxPasswordsPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDropboxPasswordsPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
