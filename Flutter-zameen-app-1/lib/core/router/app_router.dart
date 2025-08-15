import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zameenx/features/admin/presentation/pages/admin_dashboard_page.dart' show AdminDashboardPage;
import 'package:zameenx/features/admin/presentation/pages/admin_login_page.dart' show AdminLoginPage;
import 'package:zameenx/features/auth/presentation/pages/login_page.dart';
import 'package:zameenx/features/auth/presentation/pages/role_selection_page.dart';
import 'package:zameenx/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:zameenx/features/onboarding/presentation/pages/splash_page.dart';
import 'package:zameenx/features/agent/presentation/pages/agent_dashboard_new.dart' show AgentDashboardPage;
import 'package:zameenx/features/agent/presentation/pages/add_property_page.dart' show AddPropertyPage;
import 'package:zameenx/features/buyer/presentation/pages/buyer_dashboard_page.dart' show BuyerDashboardPage;
import 'package:zameenx/features/property/presentation/pages/property_details_page.dart' show PropertyDetailsPage;

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,  // Enable debug logging
    routes: [
      // Onboarding Routes
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      
      // Auth Routes
      GoRoute(
        path: '/role-selection',
        name: 'role-selection',
        builder: (context, state) => const RoleSelectionPage(),
      ),
      
      // Login Route
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) {
          // In go_router 16.0.0, we use pathParameters to access route parameters
          final role = state.pathParameters['role'] ?? 'user';
          return LoginPage(userRole: role);
        },
      ),
      
      // Agent Dashboard
      GoRoute(
        path: '/agent-dashboard',
        name: 'agent-dashboard',
        builder: (context, state) => const AgentDashboardPage(),
      ),
      
      // Add Property
      GoRoute(
        path: '/add-property',
        name: 'add-property',
        builder: (context, state) => const AddPropertyPage(),
      ),

      // Admin Routes
      GoRoute(
        path: '/admin',
        name: 'admin',
        redirect: (context, state) => '/admin/login',
      ),
      GoRoute(
        path: '/admin/login',
        name: 'admin-login',
        builder: (context, state) => const AdminLoginPage(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          // TODO: Add authentication check here
          // final isAuthenticated = ...;
          // if (!isAuthenticated) {
          //   return const AdminLoginPage();
          // }
          return child;
        },
        routes: [
          GoRoute(
            path: '/admin/dashboard',
            name: 'admin-dashboard',
            builder: (context, state) => const AdminDashboardPage(),
          ),
          GoRoute(
            path: '/admin/agents',
            name: 'admin-agents',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Agents Management - Coming Soon')),
            ),
          ),
          GoRoute(
            path: '/admin/properties',
            name: 'admin-properties',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Properties Management - Coming Soon')),
            ),
          ),
          GoRoute(
            path: '/admin/enquiries',
            name: 'admin-enquiries',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Enquiries Management - Coming Soon')),
            ),
          ),
          GoRoute(
            path: '/admin/analytics',
            name: 'admin-analytics',
            builder: (context, state) => const Scaffold(
              body: Center(child: Text('Analytics - Coming Soon')),
            ),
          ),
        ],
      ),
      
      // Buyer Dashboard
      GoRoute(
        path: '/buyer-dashboard',
        name: 'buyer-dashboard',
        builder: (context, state) => const BuyerDashboardPage(),
      ),
      
      // Property Details
      GoRoute(
        path: '/property-details/:id',
        name: 'property-details',
        builder: (context, state) {
          try {
            final id = state.pathParameters['id'] ?? '1';
            
            // Mock property data - in a real app, this would come from a service or database
            final mockProperties = [
              {
                'id': '1',
                'title': 'Agricultural Land - 2 Acres',
                'location': 'Lonavala, Maharashtra',
                'size': 87120.0, // 2 acres in sq.ft
                'price': 5000000.0,
                'status': 'Active',
                'imageUrls': [
                  'https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1932&q=80',
                ],
                'documents': [
                  {'name': '7/12 Document', 'type': 'Land Record'},
                  {'name': 'NA Certificate', 'type': 'Approval'},
                ],
                'tags': ['Agriculture', 'NA', 'Residential'],
                'sizeUnit': 'sq.ft',
                'type': 'Agricultural Land',
                'listedDate': '01/08/2023',
                'description': 'This is a beautiful agricultural land located in a prime location with great connectivity and amenities nearby. The land is flat and ready for farming. It has good road access and water supply is available nearby.',
              },
              {
                'id': '2',
                'title': 'Residential Plot - 5000 sq.ft',
                'location': 'Pune, Maharashtra',
                'size': 5000.0,
                'price': 7500000.0,
                'status': 'Active',
                'imageUrls': [
                  'https://images.unsplash.com/photo-1600585152220-90363fe7e115?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
                ],
                'documents': [
                  {'name': '7/12 Document', 'type': 'Land Record'},
                  {'name': 'NA Certificate', 'type': 'Approval'},
                  {'name': 'Ferfar Document', 'type': 'Land Record'},
                ],
                'tags': ['Residential', 'NA', 'Corner Plot'],
                'sizeUnit': 'sq.ft',
                'type': 'Residential Plot',
                'listedDate': '15/07/2023',
                'description': 'Premium residential plot in a well-developed area with all necessary approvals and clear titles. The plot is ready for construction with all utilities available at the site.',
              },
            ];
            
            // Find the property with the matching ID
            final propertyData = mockProperties.firstWhere(
              (p) => p['id'] == id,
              orElse: () => mockProperties[0], // Default to first property if not found
            ) as Map<String, dynamic>;
            
            debugPrint('Loading property details for ID: $id');
            return PropertyDetailsPage(property: propertyData);
          } catch (e) {
            // Return a default property if there's any error
            debugPrint('Error loading property details: $e');
            return PropertyDetailsPage(
              property: {
                'id': 'error-${DateTime.now().millisecondsSinceEpoch}',
                'title': 'Error Loading Property',
                'location': 'Unknown',
                'size': 0.0,  // Ensure this is a double
                'price': 0.0,  // Ensure this is a double
                'status': 'Error',
                'imageUrls': ['https://via.placeholder.com/800x500?text=Error+Loading'],
                'documents': [],
                'tags': [],
                'sizeUnit': 'sq.ft',
                'type': 'Unknown',
                'listedDate': DateTime.now().toString(),
                'description': 'There was an error loading the property details. Please try again later.',
                'documents': [],
                'tags': [],
                'sizeUnit': 'sq.ft',
                'type': 'Unknown',
                'listedDate': 'N/A',
                'description': 'There was an error loading this property. Please try again later.',
              },
            );
          }
        },
      ),
      
      // Redirect any unknown route to splash
      GoRoute(
        path: '/:pathMatch(.*)*',
        redirect: (context, state) => '/splash',
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri.path}'),
      ),
    ),
  );
  
  // Print all registered routes for debugging
  debugPrint('Registered routes:');
  router.routerDelegate.currentConfiguration.routes.forEach((route) {
    debugPrint('- ${route.name} (${route.path})');
  });
  
  return router;
});