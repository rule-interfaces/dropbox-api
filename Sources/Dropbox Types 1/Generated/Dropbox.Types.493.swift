import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAppLogInfoOther: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public var tag: String
        public var appId: String?
        public var displayName: String?

        public init(tag: String, appId: String? = nil, displayName: String? = nil) {
            self.tag = tag
            self.appId = appId
            self.displayName = displayName
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumAccountTakeover: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover.Tag

        public init() {
            self.tag = .accountTakeover
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountTakeover = "account_takeover"
    }
}
