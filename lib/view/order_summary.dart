import 'package:courtbooking/view/payment_method.dart';
import 'package:courtbooking/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:from_css_color/from_css_color.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Summary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w800, fontSize: 20),
        ),
        centerTitle: true,
        elevation: 2,
        shadowColor: Colors.black,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 30),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Basketball Court A",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Indoor || Air Conditioner",
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    SizedBox(height: 50),
                    Row(
                      children: [
                        Icon(Icons.calendar_month_rounded),
                        SizedBox(width: 5),
                        Text(
                          "Date",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Monday, Apr 30",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(thickness: 1, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.hourglass_bottom),
                        SizedBox(width: 5),
                        Text(
                          "Duration",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "2 Hours",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                      child: Center(
                        child: Divider(thickness: 1, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(Icons.discount_rounded),
                        SizedBox(width: 5),
                        Text(
                          "Price per hour",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 90.000",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 70),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Subtotal (2 Hours)",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 180.000",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Service Fee",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 10.000",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        SizedBox(width: 5),
                        Text(
                          "Total",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        Spacer(),
                        Text(
                          "Rp. 190.000",
                          style: GoogleFonts.poppins(
                            color: fromCssColor("#4B5563"),
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 70),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info),
                        SizedBox(width: 9),
                        Text(
                          "Booking Policy",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 33),
                      child: Text(
                        "Free concellation up to 5 hours before your booking time. Equipment rental available on site",
                        style: GoogleFonts.poppins(
                          color: fromCssColor("#4B5563"),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(thickness: 1),
              CustomButton(
                textButton: "Choose Payment Method ",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentMethod()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
