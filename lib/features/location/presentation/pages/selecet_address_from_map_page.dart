import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/widgets/app_snackbar.dart';
import 'package:multivendorsapp/core/widgets/states/empty_view.dart';
import 'package:multivendorsapp/core/widgets/loading/loading_overlay.dart';
import '../../../../core/utils/extensions/context_ext.dart';
import '../cubits/location_cubit.dart';
import '../cubits/location_state.dart';
import '../widgets/map_widget.dart';
import '../widgets/center_pin_widget.dart';
import '../widgets/top_bar_widget.dart';
import '../widgets/search_results_widget.dart';

/// Location selection page with clean UI
class SelectAddressFromMapPage extends StatelessWidget {
  const SelectAddressFromMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SelectAddressFromMapView();
  }
}

class _SelectAddressFromMapView extends StatefulWidget {
  const _SelectAddressFromMapView();

  @override
  State<_SelectAddressFromMapView> createState() =>
      _SelectAddressFromMapViewState();
}

class _SelectAddressFromMapViewState extends State<_SelectAddressFromMapView> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  final ll.LatLng _initialPosition = const ll.LatLng(24.7136, 46.6753);

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LocationCubit, LocationState>(
        listener: (context, state) {
          // Show error snackbar using core widget
          if (state.errorMessage != null) {
            AppSnackbar.error(context, state.errorMessage!);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // ── Map Widget ──
              
              MapWidget(
                mapController: _mapController,
                initialPosition: _initialPosition,
                onPositionChanged: (coordinates) {
                  context.read<LocationCubit>().updateCoordinates(coordinates);
                },
              ),

              // ── Center Pin Widget ──
              const CenterPinWidget(),

              // ── Top Bar Widget ──
              TopBarWidget(
                searchController: _searchController,
                onBackPressed: () => Navigator.pop(context),
                onSearch: (query) {
                  context.read<LocationCubit>().searchLocations(query);
                },
              ),

              // ── Search Results Widget ──
              if (state.searchResults.isNotEmpty)
                SearchResultsWidget(
                  results: state.searchResults,
                  onResultTap: (result) {
                    context.read<LocationCubit>().selectLocation(
                      result.coordinates.latitude,
                      result.coordinates.longitude,
                    );
                    Navigator.pop(context);
                  },
                ),

              // ── Loading Overlay ──
              LoadingOverlay(isLoading: state.isLoading, child: Container()),

              // ── Empty State ──
              if (!state.isLoading && 
                  state.searchResults.isEmpty && 
                  state.selectedAddress == null)
                 EmptyView(
                  title: context.l.noData,
                  message: context.l.emptyHereDesc,
                  icon: Iconsax.location5,
                ),
            ],
          );
        },
      ),
    );
  }
}

