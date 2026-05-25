import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class   extends StatefulWidget {
  final String serviceName;

  const BookingScreen({
    super.key,
    required this.serviceName,
  });

 @override
              onDaySelected: (selected, focused) {
                setState(() {
                  selectedDay = selected;
                });
              },
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: slots.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final time = slots[index];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selectedTime == time
                            ? Colors.pink
                            : Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(time),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Booking Confirmed 💖'),
                  ),
                );
              },
              child: const Text('Confirm Booking'),
            )
          ],
        ),
      ),
    );
  }
}