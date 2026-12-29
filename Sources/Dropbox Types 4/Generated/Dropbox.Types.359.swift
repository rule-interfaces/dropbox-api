import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLabelTypeTestOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLabelTypeTestOnly.Tag

        public init() {
            self.tag = .testOnly
        }

        private init(tag: Dropbox.TeamLogLabelTypeTestOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLabelTypeTestOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLabelTypeTestOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOnly = "test_only"
    }
}
