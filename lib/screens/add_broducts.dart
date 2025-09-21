import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store/models/product_model.dart';
import 'package:store/services/add_product.dart';
import 'package:store/widgets/custom_button.dart';
import 'package:store/widgets/custom_text_field.dart';

class AddBroducts extends StatefulWidget {
  AddBroducts({this.description, this.image, this.price, this.productName});
  static String id = 'add product';
  String? productName, description, image;
  String? price;

  @override
  State<AddBroducts> createState() => _AddBroductsState();
}

class _AddBroductsState extends State<AddBroducts> {
  bool isLoding = false;
  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoding,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: const Text(
              'Add Product',
              style: TextStyle(
                color: Colors.black,
              ),
            ),
            centerTitle: true,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 100,
                    ),
                    CustomTextField(
                      onChanged: (data) {
                        widget.productName = data;
                      },
                      hintText: 'Product Name',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextField(
                      onChanged: (data) {
                        widget.description = data;
                      },
                      hintText: 'Description',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextField(
                      inputType: TextInputType.number,
                      onChanged: (data) {
                        widget.price = data;
                      },
                      hintText: 'Price',
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    CustomTextField(
                      onChanged: (data) {
                        widget.image = data;
                      },
                      hintText: 'Image',
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    CustomButton(
                      onTap: () async {
                        isLoding = true;
                        setState(() {});

                        try {
                          await addProduct(product);
                          print('sucsses');
                        } catch (e) {
                          print(e.toString());
                        }

                        setState(() {});
                        isLoding = false;
                      },
                      text: 'Add',
                    ),
                  ]),
            ),
          )),
    );
  }

  Future<void> addProduct(ProductModel product) async {
    await AddProductServices().addProduct(
        title: widget.productName == null ? product.title : widget.productName!,
        price: widget.price == null ? product.price.toString() : widget.price!,
        desc: widget.description == null
            ? product.description
            : widget.description!,
        image: widget.image == null ? product.image : widget.image!,
        category: product.category);
  }
}
