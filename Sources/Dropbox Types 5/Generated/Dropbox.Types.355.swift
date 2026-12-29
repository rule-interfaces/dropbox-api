import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSsoPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSsoPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamPoliciesSsoPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSsoPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSsoPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
