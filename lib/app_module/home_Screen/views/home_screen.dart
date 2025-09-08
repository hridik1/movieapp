import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/app_module/home_Screen/bloc/home_bloc.dart';
import 'package:movie_app/app_module/home_Screen/widgets/card_movie_widget.dart';
import 'package:movie_app/app_module/home_Screen/widgets/upcomming_movie_card_widget.dart';
import 'package:movie_app/app_module/movieDetails_Screen/views/moviedetails_screen.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> bannerImages = [
    "https://i.ibb.co/2Y5sNhL/doctor-strange.jpg",
    "https://i.ibb.co/2y9wMkf/superman.jpg",
    "https://i.ibb.co/4mRz5nL/f1.jpg",
  ];

  final List<String> trendingMovies = [
    "https://i.ibb.co/0F2Y9Tf/tenet.jpg",
    "https://i.ibb.co/ZG7Gyp0/invincible.jpg",
    "https://i.ibb.co/jvNtD6L/peaky.jpg",
  ];

  final List<String> upcomingMovies = [
    "https://i.ibb.co/rFRGQHj/jurassic.jpg",
    "https://i.ibb.co/k2y7wtt/serene.jpg",
    "https://i.ibb.co/x5PgLgH/dune.jpg",
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    apicall();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Search Movie",
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                    filled: true,
                    fillColor: Colors.grey[900],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              CarouselSlider(
                options: CarouselOptions(
                  height: 250,
                  enlargeCenterPage: true,
                  autoPlay: true,
                ),
                items: bannerImages.map((imgUrl) {
                  return Image.network(imgUrl, fit: BoxFit.fitWidth);
                }).toList(),
              ),

              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Trending Movie Near You",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    switch (state) {
                      case HomeStateInitial():
                        return SizedBox();
                      case HomeStateLoading():
                        return Center(child: CircularProgressIndicator());
                      case HomeStateError(message: final message):
                        return Center(
                          child: Text(
                            message,
                            style: TextStyle(color: Colors.white),
                          ),
                        );
                      case HomeStateLoaded(movieList: final movieList):
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: movieList.search.length,
                          itemBuilder: (context, index) {
                            return MovieCard(
                              imgUrl: movieList.search[index].poster,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MovieBookingPage(),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      default:
                        return SizedBox();
                    }
                  },
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Upcoming",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 160,
                child: BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) {
                    switch (state) {
                      case HomeStateInitial():
                        return SizedBox();
                      case HomeStateLoading():
                        return Center(child: CircularProgressIndicator());
                      case HomeStateError(message: final message):
                        return Center(
                          child: Text(
                            message,
                            style: TextStyle(color: Colors.white),
                          ),
                        );
                      case HomeStateLoaded(movieList: final movieList):
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: movieList.search.length,
                          itemBuilder: (context, index) {
                            return UpcomingMovieCard(
                              imgUrl: movieList.search[index].poster,
                              buttontext: "Book Now",
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MovieBookingPage(),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      default:
                        return SizedBox();
                    }
                  },
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void apicall() {
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    homeBloc.add(HomeEvent.fetchMovieList(movieName: ''));
  }
}
