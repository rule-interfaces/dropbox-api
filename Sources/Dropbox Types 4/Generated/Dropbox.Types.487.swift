import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFlexibleFileNamesPolicyOffDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault.Tag

        public init() {
            self.tag = .offDefault
        }

        private init(tag: Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFlexibleFileNamesPolicyOffDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offDefault = "off_default"
    }
}
