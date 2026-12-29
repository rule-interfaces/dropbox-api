public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminAlertCategoryEnum: Hashable, Sendable, JSON.Coded {
        indirect case accountTakeover(Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover)
        indirect case dataLossProtection(Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection)
        indirect case informationGovernance(Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance)
        indirect case malwareSharing(Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing)
        indirect case massiveFileOperation(Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation)
        indirect case na(Dropbox.TeamLogAdminAlertCategoryEnumNa)
        indirect case threatManagement(Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnum {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("account_takeover") { return .accountTakeover(try Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("data_loss_protection") { return .dataLossProtection(try Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("information_governance") {
                    return .informationGovernance(try Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("malware_sharing") { return .malwareSharing(try Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("massive_file_operation") {
                    return .massiveFileOperation(try Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("na") { return .na(try Dropbox.TeamLogAdminAlertCategoryEnumNa.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("threat_management") { return .threatManagement(try Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accountTakeover(let value): try Dropbox.TeamLogAdminAlertCategoryEnumAccountTakeover.coder.json(value)
                case .dataLossProtection(let value): try Dropbox.TeamLogAdminAlertCategoryEnumDataLossProtection.coder.json(value)
                case .informationGovernance(let value): try Dropbox.TeamLogAdminAlertCategoryEnumInformationGovernance.coder.json(value)
                case .malwareSharing(let value): try Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing.coder.json(value)
                case .massiveFileOperation(let value): try Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation.coder.json(value)
                case .na(let value): try Dropbox.TeamLogAdminAlertCategoryEnumNa.coder.json(value)
                case .threatManagement(let value): try Dropbox.TeamLogAdminAlertCategoryEnumThreatManagement.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
