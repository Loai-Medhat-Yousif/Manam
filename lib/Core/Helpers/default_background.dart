import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:manam/Controllers/Cubit/Ai-Therapy-Cubit/ai_therapy_cubit.dart';
import 'package:manam/Presentation/Views/Ai-Therapy-Views/ai_therapy_view.dart';
import 'package:manam/Repository/Services/Ai-Therapy-Service/ai_therapy_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DefaultBackground extends StatelessWidget {
  final Widget body;
  final bool? fab;
  const DefaultBackground({super.key, required this.body, this.fab});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F1026), Color(0xFF2B2D6E)],
          ),
        ),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Colors.transparent,
          body: body,
          floatingActionButton: fab != null
              ? FloatingActionButton(
                  child: Icon(Icons.wechat),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (context) => TherapistCubit(
                            TherapistService(
                              Supabase.instance.client,
                              http.Client(),
                            ),
                          )..loadHistory(),
                          child: const AiTherapyView(),
                        ),
                      ),
                    );
                  },
                )
              : null,
        ),
      ),
    );
  }
}
