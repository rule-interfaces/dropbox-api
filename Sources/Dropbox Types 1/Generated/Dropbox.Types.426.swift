import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCommonMemberSpaceLimitTypeStopSync: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamCommonMemberSpaceLimitTypeStopSync.Tag

        public init() {
            self.tag = .stopSync
        }

        private init(tag: Dropbox.TeamCommonMemberSpaceLimitTypeStopSync.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeStopSync.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamCommonMemberSpaceLimitTypeStopSync {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopSync = "stop_sync"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDimensions: Hashable, Sendable, JSON.Coded {
        public var height: UInt64
        public var width: UInt64

        public init(height: UInt64, width: UInt64) {
            self.height = height
            self.width = width
        }
    }
}
