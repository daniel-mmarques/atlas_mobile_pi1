import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/core/theme/app_theme.dart';
import 'package:atlas_mobile_pi1/core/theme/app_theme_id.dart';
import 'package:atlas_mobile_pi1/features/auth/presentation/widgets/auth_flow_scaffold.dart';
import 'package:atlas_mobile_pi1/l10n/app_localizations.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:atlas_mobile_pi1/ui/components/platinum_icon_button.dart';
import 'package:atlas_mobile_pi1/ui/widgets/feed/feed_section_switch.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _Viewport = ({double width, double height});

const _viewports = <_Viewport>[
  (width: 320, height: 568),
  (width: 390, height: 844),
];

void _configureView(
  WidgetTester tester,
  _Viewport viewport, {
  double keyboardInset = 0,
}) {
  final view = tester.view;
  view.physicalSize = Size(viewport.width, viewport.height);
  view.devicePixelRatio = 1;
  view.padding = const FakeViewPadding(top: 47, bottom: 34);
  view.viewPadding = const FakeViewPadding(top: 47, bottom: 34);
  view.viewInsets = FakeViewPadding(bottom: keyboardInset);
  addTearDown(view.resetPhysicalSize);
  addTearDown(view.resetDevicePixelRatio);
  addTearDown(view.resetPadding);
  addTearDown(view.resetViewPadding);
  addTearDown(view.resetViewInsets);
}

Widget _app(Widget home) {
  return MaterialApp(
    theme: AppThemes.of(AppThemeId.light),
    locale: const Locale('pt'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

void main() {
  group('Layout safety', () {
    for (final viewport in _viewports) {
      testWidgets(
        'AuthFlowScaffold não overflowa em ${viewport.width}x${viewport.height}',
        (tester) async {
          _configureView(tester, viewport);

          await tester.pumpWidget(
            _app(
              AuthFlowScaffold(
                stepCount: 5,
                stepIndex: 1,
                title: 'Bem-vindo ao Atlas',
                subtitle:
                    'Complete seu perfil para continuar usando o aplicativo.',
                body: const Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(decoration: InputDecoration(labelText: 'Email')),
                    SizedBox(height: 12),
                    AuthFlowError('Algo deu errado ao continuar.'),
                  ],
                ),
                primaryLabel: 'Continuar',
                onPrimary: () {},
                onBack: () {},
                secondaryLabel: 'Pular',
                onSecondary: () {},
                inlineLabel: 'Google',
                onInline: () {},
                belowPrimary: const Text(
                  'Ao continuar você aceita os termos.',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),
          );
          await tester.pump();

          expect(tester.takeException(), isNull);
          expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);

          final button = tester.getRect(find.byType(IconButton).first);
          expect(button.width, greaterThanOrEqualTo(AppSpacing.minTouch));
          expect(button.height, greaterThanOrEqualTo(AppSpacing.minTouch));

          final primary = tester.widget<AppActionButton>(
            find.ancestor(
              of: find.text('Continuar'),
              matching: find.byType(AppActionButton),
            ),
          );
          if (viewport.width < 360) {
            expect(primary.size, isNot(AppActionButtonSize.lg));
            expect(
              AppActionButtonMetrics.of(primary.size!).height,
              lessThan(AppActionButtonMetrics.lg.height),
            );
          } else {
            expect(primary.size, AppActionButtonSize.lg);
          }
        },
      );

      testWidgets(
        'AuthFlowScaffold com teclado não overflowa em ${viewport.width}x${viewport.height}',
        (tester) async {
          _configureView(tester, viewport, keyboardInset: 280);

          await tester.pumpWidget(
            _app(
              AuthFlowScaffold(
                stepCount: 3,
                stepIndex: 0,
                title: 'Login',
                subtitle: 'Entre com seu email.',
                body: const TextField(
                  decoration: InputDecoration(labelText: 'Senha'),
                ),
                primaryLabel: 'Entrar',
                onPrimary: () {},
                onBack: () {},
                footer: const AuthFlowError('Credenciais inválidas'),
              ),
            ),
          );
          await tester.pump();

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'Feed header compacto não overflowa em ${viewport.width}x${viewport.height}',
        (tester) async {
          _configureView(tester, viewport);

          await tester.pumpWidget(
            _app(
              Scaffold(
                body: SafeArea(
                  child: SizedBox(
                    height: AppSpacing.shellHeaderHeight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageHorizontal,
                      ),
                      child: Row(
                        children: [
                          AppIconButton(
                            icon: Icons.search_rounded,
                            onPressed: () {},
                            backgroundColor: Colors.transparent,
                          ),
                          Expanded(
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: FeedSectionSwitch(
                                  selected: FeedType.discover,
                                  onChanged: (_) {},
                                ),
                              ),
                            ),
                          ),
                          AppIconButton(
                            icon: Icons.chat_bubble_outline_rounded,
                            onPressed: () {},
                            backgroundColor: Colors.transparent,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pump();

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'QR layout responsivo não overflowa em ${viewport.width}x${viewport.height}',
        (tester) async {
          _configureView(tester, viewport);

          await tester.pumpWidget(
            _app(
              Scaffold(
                appBar: AppBar(title: const Text('@user')),
                body: SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final qrSide = (constraints.maxHeight * 0.45).clamp(
                        160.0,
                        320.0,
                      );
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(26),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight - 52,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              children: [
                                SegmentedButton<int>(
                                  segments: const [
                                    ButtonSegment(
                                      value: 0,
                                      label: Text('Chat'),
                                    ),
                                    ButtonSegment(
                                      value: 1,
                                      label: Text('Coach'),
                                    ),
                                  ],
                                  selected: const {0},
                                  onSelectionChanged: (_) {},
                                ),
                                const SizedBox(height: AppSpacing.lg),
                                const Text(
                                  'Escaneie para iniciar uma conversa',
                                ),
                                const SizedBox(height: AppSpacing.lg),
                                Container(
                                  height: qrSide,
                                  width: double.infinity,
                                  color: Colors.grey.shade200,
                                  child: const Center(child: Text('QR')),
                                ),
                                const Spacer(),
                                const SizedBox(height: AppSpacing.lg),
                                AppActionButton(
                                  label: 'Copiar link',
                                  emphasized: true,
                                  onTap: () {},
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
          await tester.pump();

          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}
