import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogLoginMethodSaml: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogLoginMethodSaml.Tag

        public init() {
            self.tag = .saml
        }

        private init(tag: Dropbox.TeamLogLoginMethodSaml.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogLoginMethodSaml.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogLoginMethodSaml {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case saml
    }
}
