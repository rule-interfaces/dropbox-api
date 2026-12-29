import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleBillingAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleBillingAdmin.Tag

        public init() {
            self.tag = .billingAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleBillingAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleBillingAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleBillingAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingAdmin = "billing_admin"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminRoleComplianceAdmin: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminRoleComplianceAdmin.Tag

        public init() {
            self.tag = .complianceAdmin
        }

        private init(tag: Dropbox.TeamLogAdminRoleComplianceAdmin.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminRoleComplianceAdmin.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminRoleComplianceAdmin {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complianceAdmin = "compliance_admin"
    }
}
