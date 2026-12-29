import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryDevices: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryDevices.Tag

        public init() {
            self.tag = .devices
        }

        private init(tag: Dropbox.TeamLogEventCategoryDevices.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryDevices.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryDevices {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case devices
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryDomains: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryDomains.Tag

        public init() {
            self.tag = .domains
        }

        private init(tag: Dropbox.TeamLogEventCategoryDomains.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryDomains.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryDomains {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domains
    }
}
