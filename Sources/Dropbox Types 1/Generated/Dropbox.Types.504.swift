import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackTypeReferenceContainer: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackTypeReferenceContainer.Tag

        public init() {
            self.tag = .referenceContainer
        }

        private init(tag: Dropbox.TeamLogDashStackTypeReferenceContainer.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackTypeReferenceContainer.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackTypeReferenceContainer {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceContainer = "reference_container"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackTypeUnknown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackTypeUnknown.Tag

        public init() {
            self.tag = .unknown
        }

        private init(tag: Dropbox.TeamLogDashStackTypeUnknown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackTypeUnknown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackTypeUnknown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
