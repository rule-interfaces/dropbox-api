import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSsoPolicyOptional: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSsoPolicyOptional.Tag

        public init() {
            self.tag = .optional
        }

        private init(tag: Dropbox.TeamPoliciesSsoPolicyOptional.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSsoPolicyOptional.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSsoPolicyOptional {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optional
    }
}
