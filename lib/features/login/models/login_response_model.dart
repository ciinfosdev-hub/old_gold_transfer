
class LoginResponseModel {
  final List<LoginResult> result;

  LoginResponseModel({
    required this.result,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      result: (json['Result'] as List<dynamic>?)
          ?.map((e) => LoginResult.fromJson(e))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Result': result.map((e) => e.toJson()).toList(),
    };
  }

  // GET FIRST RESULT
  LoginResult? get firstResult =>
      result.isNotEmpty ? result.first : null;

  // CHECK LOGIN SUCCESS
  bool get isSuccess =>
      firstResult?.status.toUpperCase() == 'SUCCESS';
}

class LoginResult {
  final String status;
  final String employeeCode;
  final String employeeName;
  final String departmentName;
  final String designation;
  final String email;
  final String mobile;
  final String roEmployeeCode;
  final String roEmployeeName;
  final String roDepartment;
  final String roDesignation;
  final String branchID;
  final String branchName;

  LoginResult({
    required this.status,
    required this.employeeCode,
    required this.employeeName,
    required this.departmentName,
    required this.designation,
    required this.email,
    required this.mobile,
    required this.roEmployeeCode,
    required this.roEmployeeName,
    required this.roDepartment,
    required this.roDesignation,
    required this.branchID,
    required this.branchName,
  });

  factory LoginResult.fromJson(Map<String, dynamic> json) {
    return LoginResult(
      status: json['status']?.toString() ?? '',
      employeeCode: json['EmployeeCode']?.toString() ?? '',
      employeeName: json['EmployeeName']?.toString() ?? '',
      departmentName: json['DepartmentName']?.toString() ?? '',
      designation: json['Designation']?.toString() ?? '',
      email: json['Email']?.toString() ?? '',
      mobile: json['Mobile']?.toString() ?? '',
      roEmployeeCode: json['ROEmployeecode']?.toString() ?? '',
      roEmployeeName: json['ROEmployeeName']?.toString() ?? '',
      roDepartment: json['RODepartment']?.toString() ?? '',
      roDesignation: json['RODesignation']?.toString() ?? '',
      branchID: json['BranchID']?.toString() ?? '',
      branchName: json['BranchName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'EmployeeCode': employeeCode,
      'EmployeeName': employeeName,
      'DepartmentName': departmentName,
      'Designation': designation,
      'Email': email,
      'Mobile': mobile,
      'ROEmployeecode': roEmployeeCode,
      'ROEmployeeName': roEmployeeName,
      'RODepartment': roDepartment,
      'RODesignation': roDesignation,
      'BranchID': branchID,
      'BranchName': branchName,
    };
  }
}
