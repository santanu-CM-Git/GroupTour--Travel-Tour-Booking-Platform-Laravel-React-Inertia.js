<?php

namespace App\Http\Controllers;

use App\Models\Package;
use App\Models\RecentView;
use App\Models\Wishlist;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use App\AgentHelper;
use App\UserHelper;
use App\Models\PaymentAccount;

class PackageController extends Controller
{
    //
    use AgentHelper;
    use UserHelper;

    public function create_package(Request $request)
    {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'location' => 'required|string|max:255|exists:locations,name',
            'location_id' => 'required|exists:locations,id',
            'description' => 'required|string',
            'cover_photo' => 'nullable|image|mimes:jpeg,png,jpg,webp',
            'seat_slots' => 'nullable|integer',
            'price' => 'required|numeric|min:1',
            'discounted_price' => 'required|numeric|min:1',
            'children_price' => 'nullable',
            'date_type' => 'required|boolean',
            'start_date' => 'nullable|date',
            'end_date' => 'required|date|after:today',

            'itinerary' => 'required|array|min:1',
            'itinerary.*.day' => 'required|integer|min:1|distinct',
            'itinerary.*.description' => 'required|string',
            'itinerary.*.images' => 'nullable|array',
            'itinerary.*.images.*' => 'nullable|image|mimes:jpeg,png,jpg,webp',

            'refund' => 'nullable|array',
            'document' => 'nullable|string',
            'package_inclusion' => 'nullable|string',
            'package_exclusion' => 'nullable|string',
            'customer_id' => 'nullable|integer|exists:customers,id',
        ], [
            'price.required' => 'The package price is required.',
            'price.numeric' => 'The package price must be a valid number.',
            'price.min' => 'The package price must be at least ₹1.',
            'discounted_price.required' => 'The discounted price is required.',
            'discounted_price.numeric' => 'The discounted price must be a valid number.',
            'discounted_price.min' => 'The discounted price must be at least ₹1.',
            'itinerary.required' => 'The itinerary is required. Please add at least one day to your itinerary.',
            'itinerary.array' => 'The itinerary must be a valid list.',
            'itinerary.min' => 'Please add at least one day to your itinerary.',
            'itinerary.*.day.required' => 'The day number is required for each itinerary item.',
            'itinerary.*.day.integer' => 'The day number must be a valid number.',
            'itinerary.*.day.min' => 'The day number must be at least 1.',
            'itinerary.*.day.distinct' => 'Each day number must be unique. Please do not repeat day numbers.',
            'itinerary.*.description.required' => 'The description is required for each day.',
            'itinerary.*.description.string' => 'The description must be text.',
            'itinerary.*.images.array' => 'The images must be a valid list.',
            'itinerary.*.images.*.image' => 'Each image must be a valid image file.',
            'itinerary.*.images.*.mimes' => 'Images must be in jpeg, png, jpg, or webp format.',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            // Upload the cover photo
            if ($request->cover_photo) {
                $coverPhotoPath = $request->file('cover_photo')->store('package/cover_photos', 'public');
            }
            // Process itinerary data
            $processedItinerary = [];

            foreach ($request->input('itinerary') as $index => $item) {

                $images = [];

                if ($request->hasFile("itinerary.$index.images")) {
                    foreach ($request->file("itinerary.$index.images") as $imageFile) {
                        $imagePath = $imageFile->store("package/itinerary_images", "public");
                        $images[] = $imagePath;
                    }
                }

                $processedItinerary[] = [
                    'day' => $item['day'],
                    'description' => $item['description'],
                    'images' => $images,
                ];
            }
            // dd(json_encode($processedItinerary));
            // dd(json_encode($request->refund ?? []));

            $refunds = $request->refund ?? [];

            usort($refunds, function ($a, $b) {
                return intval($b['condition']) <=> intval($a['condition']);
            });

            $package = Package::create([
                'agent_id'          => $agent_id,
                'sub_agent_id'      => $sub_agent_id,
                'name'              => $request->name,
                'location'          => $request->location,
                'location_id'       => $request->location_id,
                'description'       => $request->description,
                'cover_photo'       => $coverPhotoPath ?? '',
                'seat_slots'        => $request->seat_slots ?? null,
                'price'             => $request->price ?? 0,
                'discounted_price'  => $request->discounted_price ?? 0,
                'children_price'    => $request->children_price ?? 0,
                'date_type'         => $request->date_type,
                'start_date'        => $request->start_date ?? null,
                'end_date'          => $request->end_date,
                'itinerary'         => $processedItinerary,
                'refund'            => $request->refund ?? [],
                'document'          => $request->document ?? '',
                'package_inclusion' => $request->package_inclusion ?? '',
                'package_exclusion' => $request->package_exclusion ?? '',
                'status'            => 'Active',
                'customer_id'       => $request->customer_id?? null,
            ]);
            // dd($package);
            return response()->json([
                'status' => true,
                'message' => 'Package created successfully.',
                'data' => $package
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'status' => false,
                'message' => 'Something went wrong.',
                'error' => $e->getMessage(),
            ], 500);
        }

    }

    public function update_package(Request $request)
    {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $validator = Validator::make($request->all(), [
            'package_id' => 'required|integer|exists:packages,id',
            'name' => 'required|string|max:255',
            'location' => 'required|string|max:255|exists:locations,name',
            'location_id' => 'required|exists:locations,id',
            'description' => 'required|string',
            'cover_photo' => 'nullable',
            'seat_slots' => 'nullable|integer',
            'price' => 'required|numeric|min:1',
            'discounted_price' => 'nullable|numeric|min:1',
            'children_price' => 'nullable',
            'date_type' => 'required|boolean',
            'start_date' => 'nullable|date',
            'end_date' => 'required|date|after:today',

            'itinerary' => 'required|array|min:1',
            'itinerary.*.day' => 'required|integer|min:1|distinct',
            'itinerary.*.description' => 'required|string',
            'itinerary.*.images' => 'nullable|array',
            'itinerary.*.images.*' => [
                'nullable',
                function ($attribute, $value, $fail) {
                    // Check if value is an uploaded file
                    if ($value instanceof \Illuminate\Http\UploadedFile) {
                        // Validate as image file
                        $allowedMimes = ['image/jpeg', 'image/png', 'image/jpg', 'image/webp'];
                        if (!in_array($value->getMimeType(), $allowedMimes)) {
                            $fail('The image must be a file of type: jpeg, png, jpg, webp.');
                            return;
                        }
                    } elseif (is_string($value)) {
                        // If it's a string (existing path/URL), validate length
                        if (strlen($value) > 500) {
                            $fail('The image path/URL is too long (max 500 characters).');
                        }
                    } elseif ($value !== null) {
                        // Invalid type
                        $fail('The image must be either a valid image file or a string path/URL.');
                    }
                },
            ],

            'refund' => 'nullable|array',
            'document' => 'nullable|string',
            'package_inclusion' => 'nullable|string',
            'package_exclusion' => 'nullable|string',
            'customer_id' => 'nullable|integer|exists:customers,id',
        ], [
            'price.required' => 'The package price is required.',
            'price.numeric' => 'The package price must be a valid number.',
            'price.min' => 'The package price must be at least ₹1.',
            'discounted_price.numeric' => 'The discounted price must be a valid number. Leave it empty if you don\'t want to set a discounted price.',
            'discounted_price.min' => 'The discounted price must be at least ₹1. Leave it empty if you don\'t want to set a discounted price.',
            'itinerary.required' => 'The itinerary is required. Please add at least one day to your itinerary.',
            'itinerary.array' => 'The itinerary must be a valid list.',
            'itinerary.min' => 'Please add at least one day to your itinerary.',
            'itinerary.*.day.required' => 'The day number is required for each itinerary item.',
            'itinerary.*.day.integer' => 'The day number must be a valid number.',
            'itinerary.*.day.min' => 'The day number must be at least 1.',
            'itinerary.*.day.distinct' => 'Each day number must be unique. Please do not repeat day numbers.',
            'itinerary.*.description.required' => 'The description is required for each day.',
            'itinerary.*.description.string' => 'The description must be text.',
            'itinerary.*.images.array' => 'The images must be a valid list.',
            'itinerary.*.images.*.image' => 'Each image must be a valid image file.',
            'itinerary.*.images.*.mimes' => 'Images must be in jpeg, png, jpg, or webp format.',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'errors' => $validator->errors(),
            ], 422);
        }

        try {
            // Find the package to update
            $package = Package::where('id', $request->package_id)
                ->where('agent_id', $agent_id)
                ->first();

            if (!$package) {
                return response()->json([
                    'status' => false,
                    'message' => 'Package not found or you do not have permission to update this package.'
                ], 404);
            }

            // Handle cover photo (file upload or URL)
            $coverPhotoPath = $package->cover_photo; // Keep existing photo if no new one provided
            if ($request->cover_photo) {
                // Check if it's a file upload
                if ($request->hasFile('cover_photo')) {
                    $coverPhotoPath = $request->file('cover_photo')->store('package/cover_photos', 'public');
                } else {
                    // Check if it's a URL/link
                    if (filter_var($request->cover_photo, FILTER_VALIDATE_URL)) {
                        // Extract last 3 parts of the path from URL
                        $parsedUrl = parse_url($request->cover_photo);
                        $path = $parsedUrl['path'] ?? '';
                        $pathParts = explode('/', trim($path, '/'));

                        // Get last 3 parts
                        if (count($pathParts) >= 3) {
                            $lastThreeParts = array_slice($pathParts, -3);
                            $coverPhotoPath = implode('/', $lastThreeParts);
                        }
                    } else {
                        // If it's not a URL, treat as direct path
                        $coverPhotoPath = $request->cover_photo;
                    }
                }
            }

            // Process itinerary data
            $processedItinerary = [];

            foreach ($request->input('itinerary') as $index => $item) {
                $images = [];

                // Handle file uploads
                if ($request->hasFile("itinerary.$index.images")) {
                    foreach ($request->file("itinerary.$index.images") as $imageFile) {
                        $imagePath = $imageFile->store("package/itinerary_images", "public");
                        $images[] = $imagePath;
                    }
                }

                // Handle existing image links
                if (isset($item['images']) && is_array($item['images'])) {
                    foreach ($item['images'] as $image) {
                        // Check if it's a URL/link
                        if (filter_var($image, FILTER_VALIDATE_URL)) {
                            // Extract last 3 parts of the path from URL
                            $parsedUrl = parse_url($image);
                            $path = $parsedUrl['path'] ?? '';
                            $pathParts = explode('/', trim($path, '/'));

                            // Get last 3 parts
                            if (count($pathParts) >= 3) {
                                $lastThreeParts = array_slice($pathParts, -3);
                                $extractedPath = implode('/', $lastThreeParts);
                                $images[] = $extractedPath;
                            }
                        } else {
                            // If it's not a URL, treat as direct path
                            $images[] = $image;
                        }
                    }
                }

                $processedItinerary[] = [
                    'day' => $item['day'],
                    'description' => $item['description'],
                    'images' => $images,
                ];
            }

            $refunds = $request->refund ?? [];

            usort($refunds, function ($a, $b) {
                return intval($b['condition']) <=> intval($a['condition']);
            });

            // Update the package
            $package->update([
                'name'              => $request->name,
                'location'          => $request->location,
                'location_id'       => $request->location_id,
                'description'       => $request->description,
                'cover_photo'       => $coverPhotoPath,
                'seat_slots'        => $request->seat_slots ?? null,
                'price'             => $request->price ?? 0,
                'discounted_price'  => $request->discounted_price ?? 0,
                'children_price'    => $request->children_price ?? 0,
                'date_type'         => $request->date_type,
                'start_date'        => $request->start_date ?? null,
                'end_date'          => $request->end_date,
                'itinerary'         => $processedItinerary,
                'refund'            => $request->refund ?? [],
                'document'          => $request->document ?? '',
                'package_inclusion' => $request->package_inclusion ?? '',
                'package_exclusion' => $request->package_exclusion ?? '',
                'customer_id'       => $request->customer_id ?? null,
            ]);

            return response()->json([
                'status' => true,
                'message' => 'Package updated successfully.',
                'data' => $package
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'status' => false,
                'message' => 'Something went wrong.',
                'error' => $e->getMessage(),
            ], 500);
        }
    }


    public function package_deatils (Request $request) {
        $agentInfo = $this->getAgentIds();
        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }
        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        try {
            // Step 1: Validate input
            $request->validate([
                'package_id' => 'required|integer|exists:packages,id'
            ]);

            // Step 2: Retrieve package by ID
            $packages = Package::where(['id'=>$request->package_id])->with('location','bookings','bookings.customer','bookings.co_traveller')->get();
            // Calculate average rating for each package
            $packages->each(function ($package) {
                $package->package_rating = $package->reviews->count() > 0 ? round($package->reviews->avg('star'), 1) : 0;
                unset($package->reviews); //all review list
                return $package;
            });
            // dd($package->itinerary);
            if (!$packages) {
                return response()->json([
                    'status' => false,
                    'message' => 'Package not found.'
                ]);
            }

            // Step 3: Return package details
            return response()->json([
                'status' => true,
                'message' => 'Package details fetched successfully.',
                'data' => $packages
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'status' => false,
                'message' => 'Something went wrong.',
                'error' => $e->getMessage()
            ]);
        }
    }


    public function all_packages (Request $request) {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];

        $packages = Package::where(['agent_id'=>$agent_id])->with('location')->orderBy('id','desc')->get();

        // Calculate average rating for each package
        $packages->each(function ($package) {
            $package->package_rating = $package->reviews->count() > 0 ? round($package->reviews->avg('star'), 1) : 0;
            unset($package->reviews); //all review list
            return $package;
        });


        return response()->json(['response'=>true,'message'=>'All Packages','data'=>$packages],200);

    }

    public function closed_packages(Request $request)
    {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];


        // Fetch active packages where today is between start_date and end_date
        $packages = Package::where(['agent_id' => $agent_id,'status'=>'Inactive'])

            ->with('location')
            ->get();

            // Calculate average rating for each package
        $packages->each(function ($package) {
            $package->package_rating = $package->reviews->count() > 0 ? round($package->reviews->avg('star'), 1) : 0;
            unset($package->reviews); //all review list
            return $package;
        });

        return response()->json([
            'response' => true,
            'message'  => 'Closed packages fetched successfully.',
            'data'     => $packages
        ], 200);
    }

    public function active_packages(Request $request)
    {
        $agentInfo = $this->getAgentIds();

        if ($agentInfo['error']) {
            return response()->json(['response' => false,'message'  => $agentInfo['message']], 401);
        }

        $agent_id = $agentInfo['agent_id'];
        $sub_agent_id = $agentInfo['sub_agent_id'];
        $agent = $agentInfo['agent'];


        // Fetch active packages based on date_type and date conditions
        $packages = Package::where(['agent_id' => $agent_id,'status'=>'Active'])
            ->with('location')
            ->get();

        // Calculate average rating for each package
        $packages->each(function ($package) {
            $package->package_rating = $package->reviews->count() > 0 ? round($package->reviews->avg('star'), 1) : 0;
            unset($package->reviews); //all review list
            return $package;
        });

        return response()->json([
            'response' => true,
            'message'  => 'Active packages fetched successfully.',
            'data'     => $packages
        ], 200);
    }

    public function new_packages_user (Request $request) {
        try {
            $auth = $this->getAuthenticatedUser();

            if ($auth['error']) {
                return response()->json(['response' => false,'message'  => $auth['message']], 401);
            }

            $customer = $auth['customer'];

            $request->validate([
                'flag' => 'required',
                'country' => 'nullable'
            ]);

            $today = now()->toDateString(); // Current date

            $query = Package::orderBy('id', 'desc')
            ->where('status', 'Active')
            ->whereNull('customer_id')
            ->where(function($q) {
                $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                  ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
            })
            ->where(function($q) {
                $q->whereNull('start_date')  // Include packages with NULL start_date
                  ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
            });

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
                //$query = Package::orderBy('id', 'desc');
                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });
                if ($request->has('country') && !empty($request->country)) {
                    $query->whereHas('location', function ($q) use ($request) {
                        $q->where('country', '!=', $request->country);
                    });
                }

            } else {
                //$query = Package::orderBy('id', 'desc');
                $query->whereHas('agent',function ($q) use ($request) {
                    $q->where('country', $request->country);
                });

            }

            // Fetch limited packages with pagination
                $packages = $query->limit(50)->paginate();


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
                'response' => true,
                'message'  => 'New packages fetched successfully.',
                'data'     => $packages
            ], 200);

        } catch (\Exception $e) {
            return response(['response'=>false,'message'=>$e->getMessage()],500);
        }
    }

    public function all_active_packages_user (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $today = now()->toDateString(); // Current date
        $query = Package::where('status', 'Active')
            ->whereNull('customer_id')
            ->where(function($q) {
                $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
                  ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
            })
            ->where(function($q) {
                $q->whereNull('start_date')  // Include packages with NULL start_date
                  ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
            });

        // $query->whereHas('agent',function ($q) use ($request) {
        //     $q->where('country',$request->country);
        // });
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
            'response' => true,
            'message'  => 'Active packages fetched successfully.',
            'data'     => $packages
        ], 200);

    }

    public function agent_packages (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        $request->validate([
            'agent_id' => 'required',
            'country'  => 'required',
        ]);

        $today = now()->toDateString(); // Current date
        $query = Package::where('agent_id',$request->agent_id)
        ->where('status', 'Active')
        ->whereNull('customer_id')
        ->where(function($q) {
            $q->whereNull('seat_slots')  // Include packages with NULL seat_slots
              ->orWhere('seat_slots', '>', 0); // OR packages with seat_slots > 0
        })
        ->where(function($q) {
            $q->whereNull('start_date')  // Include packages with NULL start_date
              ->orWhereDate('start_date', '>=', now()->toDateString()); // OR packages starting from today onwards
        });
        $query->whereHas('agent',function ($q) use ($request) {
            $q->where('country',$request->country);
        });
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

        return response()->json(['response'=>true,'message'=>'Agent Package','data'=>$packages],200);
    }

    public function details_packages (Request $request) {
        $auth = $this->getAuthenticatedUser();

        if ($auth['error']) {
            return response()->json(['response' => false,'message'  => $auth['message']], 401);
        }

        $customer = $auth['customer'];

        try {
            // Step 1: Validate input
            $request->validate([
                'package_id' => 'required|integer|exists:packages,id'
            ]);

            // Step 2: Retrieve package by ID
            $package = Package::with('agent','location_data')->find($request->package_id);
            // dd($package->agent->id);

            $package['agent_bank_details'] = PaymentAccount::where('agent_id',$package->agent->id)->first() ?? null;
            // dd($package['agent_bank_details']);
            $package['wishlist'] = Wishlist::where('customer_id', $customer->id)->where('package_id', $package->id)->exists() ? true : false;

            // Calculate average review from the agent's reviews
            $averageReview = 0;
            if ($package->agent) {
                $package->rating = round($package->agent->reviews->avg('star'), 1);
            }
            unset($package->agent->reviews); //all review list

            // dd($package->itinerary);
            if (!$package) {
                return response()->json([
                    'status' => false,
                    'message' => 'Package not found.'
                ]);
            }
            // For store the record for Recently viewed Section
            RecentView::create(['customer_id'=>$customer->id,'package_id'=>$request->package_id]);

            return response()->json([
                'status' => true,
                'message' => 'Package details fetched successfully.',
                'data' => $package
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'status' => false,
                'message' => 'Something went wrong.',
                'error' => $e->getMessage()
            ]);
        }

    }

}
