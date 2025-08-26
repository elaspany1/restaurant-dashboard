import 'dart:io';

import 'package:cofee_dashboard/core/services/storage_services/storage_services.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as p;

class SupabaseStorageServices implements StorageServices {
  static late Supabase _supabase;
  static initSupabase() async {
    _supabase = await Supabase.initialize(
        url: 'https://pzwdeqxvngtghctkfxbb.supabase.co',
        anonKey:
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB6d2RlcXh2bmd0Z2hjdGtmeGJiIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc1MzI5NTgxMiwiZXhwIjoyMDY4ODcxODEyfQ.KEdnwTKQ6V7tFn8jHVxp4MSXGQrzzTOGc55sZFSf9qY');
  }

  @override
  Future<Either<String, String>> uploadImage(
      {required String bucketName, required File file}) async {
    try {
      String name = p.basename(file.path);
      await _supabase.client.storage.from(bucketName).upload(
            'images/$name',
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      return right(name);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, String>> updateloadImage(
      {required String bucketName,
      required File file,
      required String oldImage}) async {
    try {
      String imageName;
      if (oldImage.isNotEmpty && file.path.isNotEmpty) {
        final uri = Uri.parse(oldImage);
        final segments = uri.pathSegments;

        // بنبدأ من index 3: [storage, v1, object, public, product-images, images, filename.jpg]
        // index 4 => اسم الباكت: product-images
        // index 5 => images/
        // index 6 => اسم الصورة

        if (segments.length >= 6) {
          final folder = segments[segments.length - 2]; // images
          final filename = segments.last; // scaled_IMG_20250725_165414.jpg
          imageName =
              '$folder/$filename'; // => images/scaled_IMG_20250725_165414.jpg
        } else {
          throw Exception('Invalid image URL');
        }
        deleteImage(bucketName: bucketName, imageName: imageName);
      }
      String name = p.basename(file.path);
      await _supabase.client.storage.from(bucketName).update(
            'images/$name',
            file,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      return right(name);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, String>> deleteImage(
      {required String bucketName, required String imageName}) async {
    try {
      await _supabase.client.storage.from(bucketName).remove([imageName]);
      return right('تم حذف الصوره');
    } catch (e) {
      return left(e.toString());
    }
  }
}
