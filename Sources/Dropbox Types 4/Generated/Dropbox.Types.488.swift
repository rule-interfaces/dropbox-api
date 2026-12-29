import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFlexibleFileNamesPolicyOptional: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFlexibleFileNamesPolicyOptional.Tag

        public init() {
            self.tag = .optional
        }

        private init(tag: Dropbox.TeamLogFlexibleFileNamesPolicyOptional.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOptional.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOptional {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case optional
    }
}
