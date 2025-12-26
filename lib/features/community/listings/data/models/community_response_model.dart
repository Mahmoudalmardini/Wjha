import '../../domain/entities/community_listings_response.dart';
import '../../domain/entities/community_listing.dart';
import 'community_listing_model.dart';

class CommunityResponseModel extends CommunityListingsResponse {
  const CommunityResponseModel({
    required super.listings,
    super.currentPage,
    super.lastPage,
    super.perPage,
    super.total,
    super.nextPageUrl,
    super.prevPageUrl,
  });

  factory CommunityResponseModel.fromJson(Map<String, dynamic> json) {
    // Parse int safely
    int? parseInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    // Handle different response formats
    Map<String, dynamic> data = json;
    
    // If response has backend success wrapper { status: true, data: {...}, message: "..." }
    if (json['status'] == true && json['data'] != null) {
      data = json['data'] as Map<String, dynamic>;
    }
    // If response has 'data' wrapper, extract it
    else if (json['data'] is Map<String, dynamic>) {
      data = json['data'] as Map<String, dynamic>;
    }

    // Parse listings array
    List<CommunityListingModel> listings = [];
    
    // Laravel pagination format: { data: [...], meta: {...}, links: {...} }
    // Or direct array: { data: [...] }
    dynamic listingsData = data['data'] ?? data['listings'] ?? data['items'] ?? [];
    
    // If data itself is a list (direct array response)
    if (data is List) {
      listingsData = data;
    }
    
    if (listingsData is List) {
      listings = listingsData
          .where((item) => item is Map<String, dynamic>)
          .map((item) => CommunityListingModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    // Parse pagination data
    int? currentPage;
    int? lastPage;
    int? perPage;
    int? total;
    String? nextPageUrl;
    String? prevPageUrl;

    // Laravel pagination format: meta contains pagination info
    if (data['meta'] != null) {
      final meta = data['meta'] as Map<String, dynamic>;
      currentPage = parseInt(meta['current_page']);
      lastPage = parseInt(meta['last_page']);
      perPage = parseInt(meta['per_page']);
      total = parseInt(meta['total']);
      
      // Handle links
      if (data['links'] is Map) {
        final links = data['links'] as Map<String, dynamic>;
        nextPageUrl = links['next']?.toString();
        prevPageUrl = links['prev']?.toString();
      }
    }
    // Alternative format: pagination data in root
    else if (data['current_page'] != null) {
      currentPage = parseInt(data['current_page']);
      lastPage = parseInt(data['last_page']);
      perPage = parseInt(data['per_page']);
      total = parseInt(data['total']);
      nextPageUrl = data['next_page_url']?.toString();
      prevPageUrl = data['prev_page_url']?.toString();
    }

    return CommunityResponseModel(
      listings: listings,
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: perPage,
      total: total,
      nextPageUrl: nextPageUrl,
      prevPageUrl: prevPageUrl,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': listings.map((e) => (e as CommunityListingModel).toJson()).toList(),
      if (currentPage != null) 'current_page': currentPage,
      if (lastPage != null) 'last_page': lastPage,
      if (perPage != null) 'per_page': perPage,
      if (total != null) 'total': total,
      if (nextPageUrl != null) 'next_page_url': nextPageUrl,
      if (prevPageUrl != null) 'prev_page_url': prevPageUrl,
    };
  }

  CommunityListingsResponse toEntity() {
    // Since CommunityListingModel extends CommunityListing,
    // we can cast the list directly
    return CommunityListingsResponse(
      listings: listings.cast<CommunityListing>(),
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: perPage,
      total: total,
      nextPageUrl: nextPageUrl,
      prevPageUrl: prevPageUrl,
    );
  }
}

