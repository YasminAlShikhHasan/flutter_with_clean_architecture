import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean/core/app_color.dart';
import 'package:flutter_clean/core/widget/loading.dart';
import 'package:flutter_clean/features/productes/presentation/bloc/cubit/pruduct_cubit_cubit.dart';
import 'package:flutter_clean/features/productes/presentation/widget/message_display_widget.dart';
import 'package:flutter_clean/features/productes/presentation/widget/product_card.dart';

class GetAllProductesPage extends StatefulWidget {
  const GetAllProductesPage({super.key});

  @override
  State<GetAllProductesPage> createState() => _GetAllProductesPageState();
}


class _GetAllProductesPageState extends State<GetAllProductesPage> {
  @override
  void setState(VoidCallback fn) {
    context.read<PruductCubitCubit>().gitPOst();
    super.setState(fn);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  AppBar _buildAppBar() => AppBar(
    backgroundColor: AppColor().appBarColor,
    elevation: 3,
    shadowColor: Colors.blueGrey,
    title: Text("Productes", style: TextStyle(color:AppColor().primarycolor,fontWeight: FontWeight.w600)),
    centerTitle: true,
  );
  Widget _buildBody() {
    return Container(
      padding: EdgeInsets.all(20),
      child: BlocConsumer<PruductCubitCubit, PruductCubitState>(
        listener: (context, state) {
          if (state is FailedGetProduct) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red[900],
                content: Text(
                  state.message,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is FailedGetProduct) {
            return MessageDisplayWidget(message: state.message);
          } else if (state is SuccessGetProduct) {
            return ProductCard(productes: state.productes);
          } else {
            return Loading();
          }
        },
      ),
    );
  }
}
