import 'package:flutter/material.dart';
import 'core/routes/app_routes.dart';

import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/employee_home_screen.dart';

import 'screens/hr_leave_requests_screen.dart';
import 'screens/hr_departments_screen.dart';
import 'screens/hr_employees_screen.dart';
import 'screens/hr_leave_management_screen.dart';
import 'screens/hr_salary_screen.dart';
import 'screens/hr_kasa_screen.dart';

import 'screens/leave_request_screen.dart';
import 'screens/my_leaves_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/emp_salary_screen.dart';

import 'screens/placeholder_screen.dart';

void main() {
  runApp(const IkIzinTakipApp());
}

class IkIzinTakipApp extends StatelessWidget {
  const IkIzinTakipApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobil İK',
      initialRoute: AppRoutes.login,
      routes: {
        AppRoutes.login: (_) => const LoginScreen(),

        // HR
        AppRoutes.hrHome: (_) => const HomeScreen(),
        AppRoutes.hrPendingLeaves: (_) => const HrLeaveRequestsScreen(),
        AppRoutes.hrDepartments: (_) => const HrDepartmentsScreen(),
        AppRoutes.hrEmployees: (_) => const HrEmployeesScreen(),
        AppRoutes.hrLeaveManagement: (_) => const HrLeaveManagementScreen(),
        AppRoutes.hrSalary: (_) => const HrSalaryScreen(),
        AppRoutes.hrKasa: (_) => const HrKasaScreen(),

        // EMP
        AppRoutes.empHome: (_) => const EmployeeHomeScreen(),
        AppRoutes.empLeaveRequest: (_) => const LeaveRequestScreen(),
        AppRoutes.empMyLeaves: (_) => const MyLeavesScreen(),
        AppRoutes.empProfile: (_) => const ProfileScreen(),
        AppRoutes.empEditProfile: (_) => const EditProfileScreen(),
        AppRoutes.empSalary: (_) => const EmpSalaryScreen(),
      },
    );
  }
}
