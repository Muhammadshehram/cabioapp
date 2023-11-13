import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/user_provider.dart';
import 'package:riding_app/infrastructure/models/ride.dart';
import 'package:riding_app/infrastructure/services/ride.dart';
import 'package:riding_app/presentation/elements/processing_widget.dart';

import '../layout/history_card.dart';

class PassengerCompletedView extends StatelessWidget {
  const PassengerCompletedView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserProvider>(context);
    return StreamProvider.value(
        value: RideServices()
            .streamCompletedRides(user.getUserDetails()!.docId.toString()),
        initialData: [RideModel()],
        builder: (context, child) {
          List<RideModel> rideList = context.watch<List<RideModel>>();
          return rideList.isNotEmpty
              ? rideList[0].docId == null
                  ? Center(
                      child: ProcessingWidget(),
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                              itemCount: rideList.length,
                              shrinkWrap: true,
                              // physics:const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, i) {
                                return HistoryCard(
                                  model: rideList[i],
                                );
                              }),
                        ),
                      ],
                    )
              : SizedBox();
        });
  }
}
