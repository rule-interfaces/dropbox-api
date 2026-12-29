import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationErrorMemberFolderInsufficientQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota.Tag

        public init() {
            self.tag = .memberFolderInsufficientQuota
        }

        private init(tag: Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationErrorMemberFolderInsufficientQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberFolderInsufficientQuota = "member_folder_insufficient_quota"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAlertRecipientsSettingTypeCustomList: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAlertRecipientsSettingTypeCustomList.Tag

        public init() {
            self.tag = .customList
        }

        private init(tag: Dropbox.TeamLogAlertRecipientsSettingTypeCustomList.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeCustomList.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAlertRecipientsSettingTypeCustomList {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customList = "custom_list"
    }
}
