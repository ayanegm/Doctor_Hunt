import 'package:dio/dio.dart';
import 'package:doctor_hunt/core/widgets/custom_scaffold.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MedicalAnalyzerPage extends StatefulWidget {
  const MedicalAnalyzerPage({super.key});

  @override
  State<MedicalAnalyzerPage> createState() => _MedicalAnalyzerPageState();
}

class _MedicalAnalyzerPageState extends State<MedicalAnalyzerPage> {
  bool _isLoading = false;
  String _analysisResult = "";
  String _selectedFileName = "";

  // Replace with your actual Groq API Key
  final String _groqApiKey = "";

  Future<void> _processAndAnalyzePdf() async {
    try {
      // 1. Pick the PDF file
      FilePickerResult? result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        withData: true, // Crucial to get file bytes in memory
      );

      if (result == null || result.files.first.bytes == null) {
        return; // User canceled
      }

      setState(() {
        _isLoading = true;
        _analysisResult = "";
        _selectedFileName = result.files.first.name;
      });

      PlatformFile file = result.files.first;

      // 2. Extract text locally from PDF bytes using Syncfusion
      final PdfDocument document = PdfDocument(inputBytes: file.bytes!);
      String extractedText = PdfTextExtractor(document).extractText();
      document.dispose();

      if (extractedText.trim().isEmpty) {
        throw Exception(
          "Could not extract text from this PDF. It might be scanned or image-based.",
        );
      }

      // 3. Send the extracted text directly to Groq API using Dio
      await _callGroqApi(extractedText);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _callGroqApi(String medicalText) async {
    Dio dio = Dio();

    // Groq OpenAI-compatible chat completion endpoint
    const String url = "https://api.groq.com/openai/v1/chat/completions";

    try {
      final response = await dio.post(
        url,
        options: Options(
          headers: {
            "Authorization": "Bearer $_groqApiKey",
            "Content-Type": "application/json",
          },
        ),
        data: {
          "model": "qwen/qwen3.8-27b", // Or your preferred Groq model
          "messages": [
            {
              "role": "system",
              "content":
                  "You are an expert medical assistant and health educator. Analyze the provided medical lab report clearly. Highlight values outside normal ranges, explain what tests measure, and provide educational guidance.",
            },
            {
              "role": "user",
              "content":
                  "Medical Report Text:\n$medicalText\n\nProvide a detailed breakdown including:\n1. Summary of Key Results\n2. Values Outside Normal Range (if any)\n3. Simple Explanations\n4. Questions to Discuss with Your Doctor",
            },
          ],
          "temperature": 0.2,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        String content = data['choices'][0]['message']['content'];
        setState(() {
          _analysisResult = content;
        });
      } else {
        throw Exception("Failed to get analysis from Groq.");
      }
    } catch (e) {
      throw Exception("API Error: $e");
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            const Text(
              "AI Medical Report Analyzer",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Select your lab report PDF below. The app will extract the text and analyze it instantly.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _processAndAnalyzePdf,
              icon: const Icon(Icons.upload_file),
              label: Text(
                _isLoading ? "Processing & Analyzing..." : "Pick PDF & Analyze",
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
            if (_selectedFileName.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                "Selected: $_selectedFileName",
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
            const SizedBox(height: 24),
            if (_isLoading)
              const Center(child: CircularProgressIndicator())
            else if (_analysisResult.isNotEmpty) ...[
              const Text(
                "Analysis Results:",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Text(
                  _analysisResult,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
