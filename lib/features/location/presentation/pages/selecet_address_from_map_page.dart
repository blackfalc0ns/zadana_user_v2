import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/theme/colors.dart';
import 'package:multivendorsapp/core/constants/font_manger.dart';
import 'package:multivendorsapp/core/constants/styles_manger.dart';
import 'package:multivendorsapp/core/routing/routes.dart';
import 'package:multivendorsapp/core/widgets/app_button.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import '../cubits/location_cubit.dart';
import '../cubits/location_state.dart';
import '../../data/datasources/location_datasource.dart';
import '../../data/repositories/location_repository.dart';

/// Location selection page with Cubit architecture
class SelectAddressFromMapPage extends StatelessWidget {
  const SelectAddressFromMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LocationCubit(
        repository: LocationRepositoryImpl(
          dataSource: LocationDataSourceImpl(),
        ),
      ),
      child: const _SelectAddressFromMapView(),
    );
  }
}

class _SelectAddressFromMapView extends StatefulWidget {
  const _SelectAddressFromMapView();

  @override
  State<_SelectAddressFromMapView> createState() =>
      _SelectAddressFromMapViewState();
}

class _SelectAddressFromMapViewState extends State<_SelectAddressFromMapView> {
  late final MapController _mapController;
  final TextEditingController _searchController = TextEditingController();

  // Cairo, Egypt default coordinates
  final ll.LatLng _initialPosition = const ll.LatLng(30.0444, 31.2357);

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: BlocConsumer<LocationCubit, LocationState>(
        listener: (context, state) {
          // Show error snackbar
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
                action: SnackBarAction(
                  label: 'إعادة',
                  textColor: AppColors.white,
                  onPressed: () {
                    context.read<LocationCubit>().clearError();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // ── Map ──
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: _initialPosition,
                  initialZoom: 13.0,
                  onPositionChanged: (camera, hasGesture) {
                    if (hasGesture) {
                      context.read<LocationCubit>().updateCoordinates(
                        camera.center,
                      );
                    }
                  },
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.zadana.user',
                  ),
                ],
              ),

              // ── Center pin icon (always in center) ──
              const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 36),
                  child: Icon(
                    Iconsax.location5,
                    size: 48,
                    color: AppColors.primary,
                  ),
                ),
              ),

              // ── Top: Back button + Search bar ──
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                right: 16,
                child: Column(
                  children: [
                    Row(
                      children: [
                        // Back button
                        _CircleButton(
                          icon: Icons.arrow_back,
                          onTap: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 12),
                        // Search bar
                        Expanded(
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.shadow,
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _searchController,
                              style: getRegularStyle(
                                fontFamily: FontConstant.cairo,
                                fontSize: FontSize.size14,
                                color: AppColors.textPrimary,
                              ),
                              decoration: InputDecoration(
                                hintText: 'ابحث عن موقع...',
                                hintStyle: getRegularStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size14,
                                  color: AppColors.textHint,
                                ),
                                prefixIcon: const Icon(
                                  Iconsax.search_normal_1,
                                  color: AppColors.textSecondary,
                                  size: 20,
                                ),
                                suffixIcon: _searchController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(
                                          Icons.close,
                                          size: 18,
                                          color: AppColors.textSecondary,
                                        ),
                                        onPressed: () {
                                          _searchController.clear();
                                          context
                                              .read<LocationCubit>()
                                              .clearSearchResults();
                                          setState(() {});
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 14,
                                ),
                              ),
                              onChanged: (query) {
                                setState(() {});
                                if (query.trim().length >= 3) {
                                  context.read<LocationCubit>().searchLocations(
                                    query,
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Search results dropdown
                    if (state.searchResults.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(top: 8, left: 52),
                        constraints: const BoxConstraints(maxHeight: 250),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.shadow,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListView.separated(
                          shrinkWrap: true,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          itemCount: state.searchResults.length,
                          separatorBuilder: (_, __) => const Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                          ),
                          itemBuilder: (context, index) {
                            final result = state.searchResults[index];
                            return ListTile(
                              dense: true,
                              leading: const Icon(
                                Iconsax.location,
                                color: AppColors.primary,
                                size: 20,
                              ),
                              title: Text(
                                result.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: getRegularStyle(
                                  fontFamily: FontConstant.cairo,
                                  fontSize: FontSize.size12,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              onTap: () {
                                _mapController.move(result.coordinates, 15.0);
                                context.read<LocationCubit>().selectLocation(
                                  result.coordinates.latitude,
                                  result.coordinates.longitude,
                                );
                                _searchController.text = result.name;
                                context
                                    .read<LocationCubit>()
                                    .clearSearchResults();
                                FocusScope.of(context).unfocus();
                                setState(() {});
                              },
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),

              // ── Loading indicator ──
              if (state.isLoading)
                const Positioned(
                  top: 120,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),

              // ── Bottom sheet: Selected address + Confirm ──
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 20,
                    bottom: MediaQuery.of(context).padding.bottom + 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 16,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Drag handle
                      Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: AppColors.divider,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),

                      // Address info
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.primarySurface,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Iconsax.location5,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.selectedAddress ??
                                      'حرّك الخريطة لاختيار الموقع',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: getSemiBoldStyle(
                                    fontFamily: FontConstant.cairo,
                                    fontSize: FontSize.size14,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                if (state.selectedCoordinates != null)
                                  Text(
                                    '${state.selectedCoordinates!.latitude.toStringAsFixed(4)}, ${state.selectedCoordinates!.longitude.toStringAsFixed(4)}',
                                    style: getRegularStyle(
                                      fontFamily: FontConstant.cairo,
                                      fontSize: FontSize.size12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Confirm button
                      AppButton.filled(
                        text: l10n.map_page_select_button,
                        isLoading: state.isLoading,
                        onPressed: () async {
                          final center = _mapController.camera.center;
                          await context.read<LocationCubit>().selectLocation(
                            center.latitude,
                            center.longitude,
                          );
                          if (context.mounted) {
                            // MIGRATION_TODO: replace with navigation route when migrated
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              Routes.home,
                              (route) => false,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Small circular icon button for the map UI
class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      elevation: 2,
      shadowColor: AppColors.shadow,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: AppColors.textPrimary, size: 22),
        ),
      ),
    );
  }
}
