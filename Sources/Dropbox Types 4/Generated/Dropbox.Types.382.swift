import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSpaceLimitsStatusOverQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSpaceLimitsStatusOverQuota.Tag

        public init() {
            self.tag = .overQuota
        }

        private init(tag: Dropbox.TeamLogSpaceLimitsStatusOverQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSpaceLimitsStatusOverQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSpaceLimitsStatusOverQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overQuota = "over_quota"
    }
}
