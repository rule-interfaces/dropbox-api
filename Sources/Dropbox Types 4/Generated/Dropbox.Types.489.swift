import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFlexibleFileNamesPolicyOptionalDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault.Tag

        public init() {
            self.tag = .optionalDefault
        }

        private init(tag: Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOptionalDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optionalDefault = "optional_default"
    }
}
