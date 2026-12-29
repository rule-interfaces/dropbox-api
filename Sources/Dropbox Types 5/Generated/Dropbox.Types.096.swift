import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsStorageBucket: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var users: UInt64

        public init(bucket: String, users: UInt64) {
            self.bucket = bucket
            self.users = users
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderSpaceLimitCapsTypeOff: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff.Tag

        public init() {
            self.tag = .off
        }

        private init(tag: Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderSpaceLimitCapsTypeOff {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case off
    }
}
