import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusExporting: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusExporting.Tag

        public init() {
            self.tag = .exporting
        }

        private init(tag: Dropbox.TeamLegalHoldStatusExporting.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusExporting.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusExporting {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exporting
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLegalHoldStatusReleasing: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLegalHoldStatusReleasing.Tag

        public init() {
            self.tag = .releasing
        }

        private init(tag: Dropbox.TeamLegalHoldStatusReleasing.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLegalHoldStatusReleasing.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLegalHoldStatusReleasing {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case releasing
    }
}
