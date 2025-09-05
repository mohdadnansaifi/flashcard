
import 'package:feature_discovery/feature_discovery.dart';
import 'package:flashcard/screens/QACard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import '../providers/QAprovider.dart';
import 'addCardScreen.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class QAScreen extends StatefulWidget{
  @override
  State<QAScreen> createState() => _QAScreenState();
}



class _QAScreenState extends State<QAScreen> {
  final CardSwiperController controller = CardSwiperController();
  final GlobalKey _one = GlobalKey();
  bool _showcaseStarted = false;

  @override
  void initState() {
    super.initState();
    Provider.of<QAprovider>(context, listen: false).fetchQA();
  }

  Widget build(BuildContext context) {
    final provider=Provider.of<QAprovider>(context,listen: false);
    final size = MediaQuery.of(context).size;
    return ShowCaseWidget(builder: (context) {
      if (provider.qa.isEmpty && !_showcaseStarted) {
        _showcaseStarted=true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ShowCaseWidget.of(context).startShowCase([_one]);
        });
      }
      return Scaffold(
        backgroundColor: Colors.blue[100],
        body: Center(
          child: Column(


            children: [
              SizedBox(height: 70,),
              Text("Falshcards",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
              SizedBox(height: 100,),

              Consumer<QAprovider>(
                builder: (context, provider, child) {
                  if (provider.qa.isEmpty) {
                    return const Text("No Flashcards");
                  }

                  return SizedBox(
                    height: size.height * 0.4,
                    width: size.width * 0.8,
                    child: CardSwiper(
                      cardsCount: provider.qa.length,
                      numberOfCardsDisplayed: provider.qa.length > 1 ? 2 : 1,
                      backCardOffset: const Offset(-25, 25),
                      scale: 0.9,
                      isLoop: true,
                      allowedSwipeDirection: const AllowedSwipeDirection.symmetric(
                        horizontal: true,
                        vertical: false,
                      ),
                      cardBuilder: (context, index, _, __) {
                        final qa = provider.qa[index];
                        return Transform.rotate(
                          angle: 0,
                          child: QACard(qa: qa),
                        );
                      },
                    ),
                  );
                },
              ),

            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: SizedBox(
              height: 50,
              child: IconButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  showAddQADialog(context); // 👈 tumhara add card function
                },
                icon: CircleAvatar(
                  radius: 50, // circle ka size
                  backgroundColor: Colors.white, // circle ka color
                  child: Icon(
                    Icons.add,
                    size: 30,
                    color: Colors.black,
                  ),
                )
              ),
            ),
          ),
        ),
      );
    },
    );
  }
}