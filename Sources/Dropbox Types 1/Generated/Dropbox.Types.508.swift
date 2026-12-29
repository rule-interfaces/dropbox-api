import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashPreviewOptOutStatusOptedIn: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashPreviewOptOutStatusOptedIn.Tag

        public init() {
            self.tag = .optedIn
        }

        private init(tag: Dropbox.TeamLogDashPreviewOptOutStatusOptedIn.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashPreviewOptOutStatusOptedIn.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashPreviewOptOutStatusOptedIn {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optedIn = "opted_in"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashPreviewOptOutStatusOptedOut: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashPreviewOptOutStatusOptedOut.Tag

        public init() {
            self.tag = .optedOut
        }

        private init(tag: Dropbox.TeamLogDashPreviewOptOutStatusOptedOut.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashPreviewOptOutStatusOptedOut.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashPreviewOptOutStatusOptedOut {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optedOut = "opted_out"
    }
}
