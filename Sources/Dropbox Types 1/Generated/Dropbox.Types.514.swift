import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCaptureAvailabilityAvailable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCaptureAvailabilityAvailable.Tag

        public init() {
            self.tag = .available
        }

        private init(tag: Dropbox.TeamLogAccountCaptureAvailabilityAvailable.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCaptureAvailabilityAvailable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCaptureAvailabilityAvailable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case available
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccountCaptureAvailabilityUnavailable: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccountCaptureAvailabilityUnavailable.Tag

        public init() {
            self.tag = .unavailable
        }

        private init(tag: Dropbox.TeamLogAccountCaptureAvailabilityUnavailable.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAccountCaptureAvailabilityUnavailable.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccountCaptureAvailabilityUnavailable {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unavailable
    }
}
