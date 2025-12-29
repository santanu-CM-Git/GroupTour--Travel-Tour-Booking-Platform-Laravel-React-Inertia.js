<?php

namespace App\Http\Controllers;

use App\Models\Location;
use App\Models\Package;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use App\AgentHelper;
use App\Models\Agent;
use App\Models\Booking;
use App\Models\Review;
use App\Models\SearchHistory;
use App\UserHelper;
use Exception;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class LocationController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;

    public function location (Request $request) {
        try {
            $request->validate([
                'type' => 'nullable|in:international,domestic'
            ]);

            $query = Location::query();

            // Apply filter if 'type' is provided
            if ($request->has('type') && $request->type) {
                $query->where('type', $request->type);
            }

            $data = $query->get();

            // Get min and max values from all packages with consistent filtering
            $minPrice = Package::where('status', 'Active')
                ->whereNull('customer_id')
                ->where(function($q) {
                    $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                      ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                })
                ->where(function($q) {
                    $q->whereNull('start_date')  // Include packages with NULL start_date
                      ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
                })
                ->min('discounted_price') ?? 0;

            $maxPrice = Package::where('status', 'Active')
                ->whereNull('customer_id')
                ->where(function($q) {
                    $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                      ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                })
                ->where(function($q) {
                    $q->whereNull('start_date')  // Include packages with NULL start_date
                      ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
                })
                ->max('discounted_price') ?? 0;

            return response()->json([
                'response' => true,
                'message' => 'Location',
                'data' => $data,
                'min_price' => $minPrice,
                'max_price' => $maxPrice
            ], 200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }

    }

    public function top_location (Request $request) {
        Log::info('Top location request received', $request->all());
        try {
         $request->validate([
             'lat'   => 'required',
             'long'  => 'required',
             'flag'  => 'required',
             'country' => 'required'
         ]);

         $country = $request->country;

         if ($request->flag == 'domestic') {
             $query = Booking::with(['package.location' => function ($q) use ($country) {
                 $q->where('country', $country);
             }])
             ->whereHas('package.location', function ($q) use ($country) {
                 $q->where('country', $country);
             });


         } else if ($request->flag == 'international') {
             $query = Booking::with(['package.location' => function ($q) use ($country) {
                 $q->where('country','!=', $country);
             }])
             ->whereHas('package.location', function ($q) use ($country) {
                 $q->where('country','!=', $country);
             });

         } else {
             $query = Booking::with('package.location');

         }

         $rawResults = $query->select('package_id', DB::raw('COUNT(*) as total'))
             ->groupBy('package_id')
             ->orderByDesc('total')
             ->limit(5)
             ->get();

         $topLocations = $rawResults->map(function ($row) {
             // dd($row->package_id);
             $package = Package::where('id',$row->package_id)->with('location_data')->first();

             if (!$package || !$package->location_data) {
                 return null;
             }

             $location = $package->location_data;

             // Check if this location has any available packages (not necessarily the one from booking)
             $availablePackages = $location->package()->where('status', 'Active')
                 ->whereNull('customer_id')
                 ->where(function($q) {
                     $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                       ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                 })
                 ->where(function($q) {
                     $q->whereNull('start_date')
                       ->orWhereDate('start_date', '>=', now()->toDateString());
                 })->get();

             $lowest_price = $availablePackages->min('discounted_price') ?? 0;
             $active_packages_count = $availablePackages->count();

             // Only show location if active_packages_count > 0
             if ($active_packages_count <= 0) {
                 return null;
             }

             return [
                 'location_id' => $location->id,
                 'location_name' => $location->name,
                 'image_url' => $location->image_url,
                 'backgroud_image_url' => $location->backgroud_image_url,
                 'lowest_price' => $lowest_price,
                 'total' => $row->total,
                 'active_packages_count' => $active_packages_count
             ];
             })
             ->filter()
             ->unique('location_id')
             ->values();

         if ($topLocations->isEmpty()) {
            $locationQuery = Location::with(['package' => function ($q) {
                $q->where('status', 'Active')
                  ->whereNull('customer_id')
                  ->where(function($subQ) {
                      $subQ->whereNull('seat_slots')  // Include packages with NULL seat_slots
                            ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                  })
                  ->where(function($subQ) {
                      $subQ->whereNull('start_date')
                            ->orWhereDate('start_date', '>=', now()->toDateString());
                  });
            }])
            ->whereHas('package', function ($q) {
                $q->where('status', 'Active')
                  ->whereNull('customer_id')
                  ->where(function($subQ) {
                      $subQ->whereNull('seat_slots')  // Include packages with NULL seat_slots
                            ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                  })
                  ->where(function($subQ) {
                      $subQ->whereNull('start_date')
                            ->orWhereDate('start_date', '>=', now()->toDateString());
                  });
            })
            ->select('id', 'name', 'image', 'backgroud_image', 'country');

            if ($request->flag === 'domestic') {
                $locationQuery->where('country', $country);
            } elseif ($request->flag === 'international') {
                $locationQuery->where('country', '!=', $country);
            }

            $topLocations = $locationQuery
                ->limit(5)
                ->get()
                ->map(function ($location) {
                    $active_packages_count = $location->package->count();

                    // Only show location if active_packages_count > 0
                    if ($active_packages_count <= 0) {
                        return null;
                    }

                    return [
                        'location_id' => $location->id,
                        'location_name' => $location->name,
                        'image_url' => $location->image_url,
                        'backgroud_image_url' => $location->backgroud_image_url,
                        'lowest_price' => $location->package->min('discounted_price') ?? 0,
                        'total' => 0,
                        'active_packages_count' => $active_packages_count
                    ];
                })
                ->filter()
                ->values();
        }

        //  dd($topLocations);
         return response()->json(['response'=>true,'message'=>'data','data'=>$topLocations],200);

        } catch (\Exception $e) {
         return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function location_wise_packages (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        try {
            $request->validate([
                'location' => 'required',
                'country'  => 'required',
                'departute_date' => 'nullable',
                'return_date'    => 'nullable',
                'min_price'      => 'nullable|numeric',
                'max_price'      => 'nullable|numeric',
                'rating'         => 'nullable'
            ]);
            $today = now()->toDateString(); // Current date

            $location = Location::where('name', $request->location)->first();

            $query = Package::where('location',$request->location)
            ->where('status','Active')
            ->whereNull('customer_id')
            ->where(function($q) {
                $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                  ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
            })
            ->where(function($q) {
                $q->whereNull('start_date')  // Include packages with NULL start_date
                  ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
            });

            if ($request->country) {
                $query->wherehas('agent',function($q) use ($request) {
                    $q->where('country',$request->country);
                });
            }

            // Additional date filtering if needed
            if ($request->filled('departute_date')) {
                $query->whereDate('start_date', '<=', $request->departute_date)
                      ->whereDate('end_date', '>=', $request->departute_date);
            }

            if ($request->filled('return_date')) {
                $query->whereDate('end_date', '>=', $request->return_date);
            }

            // Clone the query for min/max price calculation before price filtering
            $priceQuery = (clone $query);
            $minPrice = $priceQuery->min('discounted_price') ?? 0;
            $maxPrice = $priceQuery->max('discounted_price') ?? 0;

            // Add price range filtering
            if ($request->filled('min_price') && $request->filled('max_price')) {
                $query->whereBetween('discounted_price', [$request->min_price, $request->max_price]);
            } elseif ($request->filled('min_price')) {
                $query->where('discounted_price', '>=', $request->min_price);
            } elseif ($request->filled('max_price')) {
                $query->where('discounted_price', '<=', $request->max_price);
            }



            if ($request->filled('rating')) {
                $maxRating = (int) $request->rating;

                $agentIds = Review::select('agent_id')
                    ->groupBy('agent_id')
                    ->havingRaw('AVG(star) >= 0 AND AVG(star) <= ?', [$maxRating])
                    ->pluck('agent_id');

                // Also include agents with no reviews
                $agentsWithoutReviews = Agent::doesntHave('reviews')->pluck('id');

                $mergedAgentIds = $agentIds->merge($agentsWithoutReviews)->unique();

                $query->whereIn('agent_id', $mergedAgentIds);
            }

            $packages = $query->paginate();
            // Add wishlist status to each package
            $packages->getCollection()->transform(function ($package) use ($customer) {
                $isWishlisted = Wishlist::where('customer_id', $customer->id)
                    ->where('package_id', $package->id)
                    ->exists();

                $package->wishlist = $isWishlisted ? true : false;

                // Calculate average review from the agent's reviews
                $averageReview = 0;
                if ($package->agent) {
                    $package->rating = round($package->agent->reviews->avg('star'), 1);
                }
                unset($package->agent->reviews); //all review list

                return $package;
            });

            return response()->json([
                'response'=>true,
                'message'=>'Location Fetch Packages',
                'data'=>$packages,
                'location'=>$location,
                'min_price'=>$minPrice,
                'max_price'=>$maxPrice
            ],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }


    public function filter (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'flag'          => 'required',
                'country'       => 'required',
                'departute_date'=> 'nullable|date',
                'return_date'   => 'nullable|date',
                'min_price'     => 'nullable|numeric',
                'max_price'     => 'nullable|numeric',
                'rating'        => 'nullable|numeric'
            ]);
            $query = Package::where('status','Active')
                ->orderBy('id', 'desc')
                ->whereNull('customer_id')
                ->where(function($q) {
                    $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                      ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
                })
                ->where(function($q) {
                    $q->whereNull('start_date')  // Include packages with NULL start_date
                      ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
                });
            // whereDate('start_date','>=',now());

            if ($request->flag == 'domestic') {

                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });
                if ($request->has('country') && !empty($request->country)) {
                    $query->whereHas('location', function ($q) use ($request) {
                        $q->where('country', $request->country);
                    });
                }

                } else if ($request->flag == 'international') {

                    $query->whereHas('agent',function ($q) use ($request) {
                        $q->where('country', $request->country);
                    });
                    if ($request->has('country') && !empty($request->country)) {
                        $query->whereHas('location', function ($q) use ($request) {
                            $q->where('country', '!=', $request->country);
                        });
                    }

                } else {

                    $query->whereHas('agent',function ($q) use ($request) {
                        $q->where('country', $request->country);
                    });

                }




            // if ($request->filled('departure_date')) {
            //     $query->whereDate('start_date', '<=', $request->departure_date)
            //           ->whereDate('end_date', '>=', $request->departure_date);
            // }

            // if ($request->filled('return_date')) {
            //     $query->whereDate('start_date', '<=', $request->return_date)
            //           ->whereDate('end_date', '>=', $request->return_date);
            // }
            if ($request->filled('departute_date') && $request->filled('return_date')) {
                // Find packages that overlap with the requested date range
                // Package is available if: start_date <= return_date AND end_date >= departure_date
                // For custom packages (start_date is null), check end_date instead
                $query->where(function($q) use ($request) {
                    $q->where(function($subQ) use ($request) {
                        // Regular packages: start_date <= return_date AND end_date >= departure_date
                        $subQ->whereNotNull('start_date')
                             ->whereDate('start_date', '<=', $request->departute_date)
                             ->whereDate('end_date', '>=', $request->return_date);
                    })->orWhere(function($subQ) use ($request) {
                        // Custom packages (start_date is null): check end_date >= departure_date
                        $subQ->whereNull('start_date')
                             ->whereDate('end_date', '>=', $request->departute_date);
                    });
                });
            } elseif ($request->filled('departute_date')) {
                // If only departure date is provided
                $query->where(function($q) use ($request) {
                    $q->where(function($subQ) use ($request) {
                        // Regular packages: end_date >= departure_date
                        $subQ->whereNotNull('start_date')
                             ->whereDate('end_date', '>=', $request->departute_date);
                    })->orWhere(function($subQ) use ($request) {
                        // Custom packages (start_date is null): end_date >= departure_date
                        $subQ->whereNull('start_date')
                             ->whereDate('end_date', '>=', $request->departute_date);
                    });
                });
            } elseif ($request->filled('return_date')) {
                // If only return date is provided
                $query->where(function($q) use ($request) {
                    $q->where(function($subQ) use ($request) {
                        // Regular packages: start_date <= return_date
                        $subQ->whereNotNull('start_date')
                             ->whereDate('start_date', '<=', $request->return_date);
                    })->orWhere(function($subQ) use ($request) {
                        // Custom packages (start_date is null): always include (no start_date restriction)
                        $subQ->whereNull('start_date');
                    });
                });
            }


            if ($request->filled('min_price') && $request->filled('max_price')) {
                $query->whereBetween('discounted_price', [$request->min_price, $request->max_price]);
            } elseif ($request->filled('min_price')) {
                $query->where('discounted_price', '>=', $request->min_price);
            } elseif ($request->filled('max_price')) {
                $query->where('discounted_price', '<=', $request->max_price);
            }

            if ($request->filled('rating')) {
                if ($request->rating == 0) {
                    $query->whereHas('agent', function($q) {
                        $q->whereDoesntHave('reviews');
                    });
                } else {
                    $query->whereHas('agent', function($q) use ($request) {
                        $q->where(function($subQ) use ($request) {
                            // Include agents with no reviews (0 rating)
                            $subQ->whereDoesntHave('reviews')
                                  // OR agents with average rating <= specified rating
                                  ->orWhereHas('reviews', function($reviewQ) use ($request) {
                                      $reviewQ->selectRaw('AVG(star) as avg_rating')
                                              ->having('avg_rating', '>=', 0)
                                              ->having('avg_rating', '<=', $request->rating);
                                  });
                        });
                    });
                }
            }


            $packages = $query->paginate(10); // paginate 10 per page (customize as needed

            $packages->getCollection()->transform(function ($package) use ($customer) {
                $isWishlisted = Wishlist::where('customer_id', $customer->id)
                    ->where('package_id', $package->id)
                    ->exists();

                $package->wishlist = $isWishlisted ? true : false;

                // Calculate average review from the agent's reviews
                $averageReview = 0;
                if ($package->agent) {
                    $package->rating = round($package->agent->reviews->avg('star'), 1);
                }
                unset($package->agent->reviews); //all review list

                return $package;
            });

            return response()->json([
                'response' => true,
                'data' => $packages
            ]);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getmessage()]);
        }
    }

    public function location_auto_complete (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            $request->validate([
                'string'  => 'required',
                'country' => 'required'
            ]);

            $location = Location::where('name', 'like', '%' . $request->string . '%')->get();
            return response()->json(['response'=>true,'message'=>'Location Data','data'=>$location],200);

        } catch (\Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function search_store (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        try {
            $request->validate([
                'string'        => 'nullable',
                'location'      => 'required',
                'location_name' => 'required'
            ]);

            $data = SearchHistory::create([
                'customer_id'   => $customer->id,
                'string'        => $request->string,
                'location'      => $request->location,
                'location_name' => $request->location_name
            ]);

            return response()->json(['response'=>true,'message'=>'Search Record Stored'],201);

        } catch (Exception $e) {
            return response()->json(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function search_history () {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        $data = SearchHistory::where(['customer_id'=>$customer->id])->orderBy('id','desc')->with('location')->limit(3)->get();
        return response()->json(['response'=>true,'message'=>'Search history','data'=>$data],200);
    }

    public function most_popular_search (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];
        $popularSearches = SearchHistory::select('location','location_name', DB::raw('COUNT(*) as total'))
        //->where('customer_id', $customer->id) // uncomment if you want per-user popular searches
        ->groupBy('location','location_name')
        // ->groupBy('location_name')
        ->orderByDesc('total')
        ->with('location')
        ->limit(3)
        ->get();

        return response()->json(['response'=>true,'message'=>'Most Searches','data'=>$popularSearches],200);
    }

}
