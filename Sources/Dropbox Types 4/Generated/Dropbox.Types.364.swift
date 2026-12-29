import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalSharingSettingUnset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalSharingSettingUnset.Tag

        public init() {
            self.tag = .unset
        }

        private init(tag: Dropbox.TeamLogExternalSharingSettingUnset.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalSharingSettingUnset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalSharingSettingUnset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unset
    }
}
