import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gift_admin/models/database_methods.dart';
import 'package:gift_admin/widgets/colors.dart';
import 'package:gift_admin/widgets/header.dart';

class Customers extends StatefulWidget {
  const Customers({super.key});

  @override
  State<Customers> createState() => _CustomersState();
}

class _CustomersState extends State<Customers> {

  final ScrollController _myScrollController =
  ScrollController();

  Stream? usersStream;

  // جلب المستخدمين
  getUsers() async {

    usersStream =
        DatabaseMethods().getUsers();

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    getUsers();
  }

  @override
  Widget build(BuildContext context) {

    return Scrollbar(
      controller: _myScrollController,
      thumbVisibility: true,

      child: SingleChildScrollView(
        controller: _myScrollController,

        child: Column(
          children: [

            const Header(),

            const SizedBox(height: 50),

            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 10),

              child: const Text(
                'العملاء',

                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
            ),

            const SizedBox(height: 30),

            StreamBuilder(
              stream: usersStream,

              builder: (context, AsyncSnapshot snapshot) {

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return ListView.builder(

                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  snapshot.data.docs.length,

                  itemBuilder: (context, index) {

                    DocumentSnapshot ds =
                    snapshot.data.docs[index];

                    return Container(

                      margin: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 10,
                      ),

                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(20),

                        border: Border.all(
                          color: mainColor,
                          width: 1,
                        ),
                      ),

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,

                        children: [

                          Wrap(
                            alignment:
                            WrapAlignment.end,

                            spacing: 20,
                            runSpacing: 10,

                            children: [

                              _buildCustomerItem(
                                Icons.person_outline,
                                ds["username"] ?? "",
                              ),

                              _buildCustomerItem(
                                Icons.phone_outlined,
                                ds["phone"] ?? "",
                              ),

                              _buildCustomerItem(
                                Icons.location_on_outlined,
                                ds["location"] ?? "",
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            )
          ],
        ),
      ),
    );
  }

  // عنصر بيانات العميل
  Widget _buildCustomerItem(
      IconData icon,
      String label,
      ) {

    return Row(
      mainAxisSize: MainAxisSize.min,

      children: [

        Text(
          label,

          style: const TextStyle(
            color: mainGrey,
            fontSize: 15,
          ),
        ),

        const SizedBox(width: 8),

        Icon(
          icon,
          color: mainColor,
          size: 20,
        ),
      ],
    );
  }
}