import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:vastu/color/appcolor.dart';

import '../api/api_service.dart';

class ProductItem extends StatelessWidget {
  final String imagePath;
  final String price;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;
  final VoidCallback? onDelete;
  final VoidCallback? onUpdate;

  const ProductItem({
    super.key,
    required this.imagePath,
    required this.price,
    required this.isFavorite,
    required this.onFavoriteToggle,
    this.onDelete,
    this.onUpdate
  });

  void _showOrderBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.4,
          maxChildSize: 0.45,
          minChildSize: 0.3,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    controller: scrollController,
                    children: [
                      Center(
                        child: Text(
                          "Order via WhatsApp",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: mainColor,
                          ),
                        ),
                      ),
                      Divider(color: mainColor),
                      const SizedBox(height: 10),
                      Text(
                        "* Tap the button below to place your order via WhatsApp. "
                        "\n* Our team will get back to you shortly with confirmation and delivery details."
                        "\n* Also chat with us for more information about product.",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 13,
                          // height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.only(left: 25, right: 25),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 20,
                            ),
                          ),
                          onPressed: () {
                            final url = Uri.parse(
                              'https://wa.me/919328706204?text=${Uri.encodeComponent("Hello, I'm interested in this product.\n🖼️ Image: $imagePath\n💰 Price: $price")}',
                            );

                            Navigator.pop(context);
                            launchUrl(url);
                          },
                          icon: Image.asset(
                            'assets/whatsapp.png',
                            height: 30,
                            width: 30,
                          ),
                          label: const Padding(
                            padding: EdgeInsets.only(left: 10),
                            child: Text(
                              "Order Now",
                              style: TextStyle(
                                fontSize: 17,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          elevation: 1,
          shadowColor: mainColor.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          color: Colors.white,
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: imagePath,
                    placeholder: (context, url) => const Padding(
                      padding: EdgeInsets.fromLTRB(20, 40, 20, 40),
                      child: SizedBox(
                        height: 25,
                        width: 25,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: mainColor,
                        ),
                      ),
                    ),

                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 10, 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        price,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => _showOrderBottomSheet(context),
                            child: Icon(
                              Icons.shopping_cart,
                              size: 21,
                              color: mainColor,
                            ),
                          ),
                          const SizedBox(width: 15),
                          GestureDetector(
                            onTap: onFavoriteToggle,
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 20,
                              color: isFavorite
                                  ? Colors.red.withOpacity(0.8)
                                  : mainColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        FutureBuilder<bool>(
          future: ApiService.isAdmin(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(); // Or small loader if you prefer
            }

            if (snapshot.hasData && snapshot.data == true) {
              return Positioned(
                top: 2,
                right: 2,
                child: PopupMenuButton<String>(
                  color: Colors.white,
                  onSelected: (value) {
                    if (value == 'delete' && onDelete != null) {
                      onDelete!();
                    } else if (value == 'update' && onUpdate != null) {
                      onUpdate!();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'update', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                ),
              );
            }
            return const SizedBox(); // Non-admins see nothing
          },
        ),
      ],
    );
  }
}
