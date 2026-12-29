import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamRemoveCustomQuotaResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamRemoveCustomQuotaResultSuccess.Tag
        public var success: Dropbox.TeamUserSelectorArg

        public init(success: Dropbox.TeamUserSelectorArg) {
            self.success = success
            self.tag = .success
        }

        private init(tag: Dropbox.TeamRemoveCustomQuotaResultSuccess.Tag, success: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.success = success
        }
    }
}

extension Dropbox.TeamRemoveCustomQuotaResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamRemoveCustomQuotaResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
