import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogExternalSharingSettingAllow: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogExternalSharingSettingAllow.Tag

        public init() {
            self.tag = .allow
        }

        private init(tag: Dropbox.TeamLogExternalSharingSettingAllow.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogExternalSharingSettingAllow.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogExternalSharingSettingAllow {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allow
    }
}
