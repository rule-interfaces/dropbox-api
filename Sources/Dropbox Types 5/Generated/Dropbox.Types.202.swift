import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesEmmStateOptional: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesEmmStateOptional.Tag

        public init() {
            self.tag = .optional
        }

        private init(tag: Dropbox.TeamPoliciesEmmStateOptional.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesEmmStateOptional.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesEmmStateOptional {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optional
    }
}
