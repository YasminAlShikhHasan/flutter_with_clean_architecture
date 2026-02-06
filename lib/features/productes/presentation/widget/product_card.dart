// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_clean/core/app_color.dart';

import 'package:flutter_clean/features/productes/domain/entites/productes.dart';

class ProductCard extends StatelessWidget {
  final List<Productes> productes;
  const ProductCard({Key? key, required this.productes}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: productes.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),

      itemBuilder: (context, index) {
        return LayoutBuilder(
          builder: (context, constraintes) {
            return Card(
            
              elevation: 2,
              color: Colors.white,
              child: Container(
                height: MediaQuery.of(context).size.height/2,
                margin: EdgeInsets.all(10),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: constraintes.maxWidth / 3,
            
                      child: Image.network(productes[index].image),
                    ),
                    Center(
                      child: Text(productes[index].title, style: TextStyle(color: AppColor().primarycolor,fontWeight: FontWeight.w700),),
                    ),
                    Expanded(flex: 2,
                      child: Text(productes[index].description)),
                    Text(productes[index].price.toString()+'\$',style: TextStyle(color: AppColor().secondaryColor)),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
