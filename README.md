# E‑Commerce Dashboard (Flutter)

 A modular Flutter admin/dashboard that demonstrates adding products and managing orders backed by Firebase Cloud Firestore and Supabase Storage. The app uses BLoC for state management and GetIt for dependency injection, with a clean feature‑first architecture.

 ## Screenshots

 <p align="center">
   <img src="screenshots/1.jpg" alt="Screenshot 1" width="32%"/>
   <img src="screenshots/2.jpg" alt="Screenshot 2" width="32%"/>
   <img src="screenshots/3.jpg" alt="Screenshot 3" width="32%"/>
 </p>
 <p align="center">
   <img src="screenshots/4.jpg" alt="Screenshot 4" width="49%"/>
   <img src="screenshots/5.jpg" alt="Screenshot 5" width="49%"/>
 </p>

 ## Features

 - **Dashboard** with navigation.
 - **Add product** with validation and image picking.
 - **Image compression** (isolate based) before upload.
 - **Upload images to Supabase Storage** and save public URL.
 - **Persist products to Firestore** in `products` collection.
 - **Orders module** to stream orders from Firestore and update status.
 - **Responsive UI helpers** via ScreenUtil, toasts, and skeleton loaders.

 ## Tech Stack

 - **Flutter** 3.35.x (see `.fvmrc`)
 - **State management**: flutter_bloc
 - **DI**: get_it
 - **Data**: cloud_firestore, firebase_core
 - **Storage**: supabase_flutter (Storage)
 - **Utilities/UI**: dartz, image_picker, image, path_provider, toastification, skeletonizer, flutter_screenutil, cached_network_image

 ## Architecture Overview

 - **Feature‑first structure** under `lib/features/*` (add_products, orders, dashboard).
 - **Core layer** (`lib/core/*`) with:
   - `services/` abstractions and implementations (Firestore, Supabase Storage, image compression).
   - `repos/` interfaces + implementations using Either for errors.
   - `utils/` for navigation, endpoints, DI, global context.
   - `helper_functions/` for small cross‑cutting helpers.

 ### Data Flow

 - **Add Product**
   1. User fills form and picks an image.
   2. `ImageCompressorService` compresses the file in an isolate.
   3. `SupabaseBucketService` uploads to bucket `products_images` under folder `images/` and returns a public URL.
   4. `ProductsRepoImpl` writes the product document to Firestore collection `products`.

 - **Orders**
   - `OrdersRepoImpl.fetchOrders()` streams documents from Firestore collection `orders` and maps them to entities.
   - `OrdersRepoImpl.updateOrder()` updates a document’s `status` field.

 ## Folder Structure (excerpt)

 ```text
 lib/
 ├─ app.dart                      # MaterialApp, routes
 ├─ main.dart                     # Bootstrap, init Firebase & Supabase, DI
 ├─ core/
 │  ├─ services/
 │  │  ├─ cloud_database/
 │  │  │  ├─ database_service.dart
 │  │  │  └─ firestore_service.dart
 │  │  ├─ cloud_file_storage/
 │  │  │  ├─ cloud_storage_service.dart
 │  │  │  └─ supabase_bucket_service.dart
 │  │  └─ image_compressor_service.dart
 │  ├─ repos/ (images_repo*, products_repo*)
 │  ├─ utils/ (service_locator.dart, end_points.dart, global_context.dart)
 │  └─ helper_functions/
 └─ features/
    ├─ add_products/ (domain, data, presentation)
    ├─ orders/ (domain, data, presentation)
    └─ dashboard/
 ```
 