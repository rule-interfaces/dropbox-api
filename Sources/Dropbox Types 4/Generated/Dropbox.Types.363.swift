import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalSharingSettingForbid: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalSharingSettingForbid.Tag

        public init() {
            self.tag = .forbid
        }

        private init(tag: Dropbox.TeamLogExternalSharingSettingForbid.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalSharingSettingForbid.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalSharingSettingForbid {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forbid
    }
}
