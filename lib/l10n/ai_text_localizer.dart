import 'package:flutter/widgets.dart';

import '../services/ai/timeline_engine.dart';

/// Localizes deterministic text produced by the scoring engine without
/// changing the language-neutral values persisted in analysis history.
class AiTextLocalizer {
  const AiTextLocalizer._();

  static String text(BuildContext context, String source) {
    final language = Localizations.localeOf(context).languageCode;
    if (language == 'tr') return source;

    final translated = _translations[language]?[source];
    if (translated != null) return translated;

    for (final pattern in _patterns) {
      final match = pattern.pattern.firstMatch(source);
      if (match != null) {
        return pattern.translate(language, match);
      }
    }
    return source;
  }

  static List<String> texts(BuildContext context, Iterable<String> values) =>
      values.map((value) => text(context, value)).toList();

  static AITimelineEvent timeline(
    BuildContext context,
    AITimelineEvent event,
  ) => AITimelineEvent(
    label: text(context, event.label),
    title: text(context, event.title),
    message: text(context, event.message),
    tone: event.tone,
  );

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'Tahmini piyasa riski kontrollü bölgede.':
          'Estimated market risk is in the controlled zone.',
      'Portföyün tahmini likiditesi güçlü.':
          'The portfolio’s estimated liquidity is strong.',
      'Tek pozisyon ağırlığı portföy riskini belirgin artırıyor.':
          'A single position is significantly increasing portfolio risk.',
      'En büyük pozisyonun ağırlığını azaltmayı değerlendirin.':
          'Consider reducing the weight of the largest position.',
      'Portföyü farklı varlık sınıfı, sektör ve para birimlerine yaymayı değerlendirin.':
          'Consider diversifying across asset classes, sectors and currencies.',
      'Portföy dağılımını düzenli aralıklarla gözden geçirin.':
          'Review the portfolio allocation regularly.',
      'Portföye farklı sektörlerden veya farklı varlık tiplerinden yeni pozisyonlar ekleyin.':
          'Add new positions from different sectors or asset classes.',
      'Farklı sektör veya varlık sınıflarından ekleme yaparak riski dağıtmayı değerlendirin.':
          'Consider spreading risk by adding different sectors or asset classes.',
      'Daha dengeli veya savunmacı varlıklar eklemeyi değerlendirin.':
          'Consider adding more balanced or defensive assets.',
      'Büyüme potansiyelini korurken risk dengesini izlemeye devam edin.':
          'Keep monitoring the risk balance while preserving growth potential.',
      'Portföyünüzü düzenli takip etmeye devam edin.':
          'Continue monitoring your portfolio regularly.',
      'AI değerlendirmesine göre portföyünüz güçlü durumda. Mevcut stratejinizi koruyabilirsiniz.':
          'According to the AI assessment, your portfolio is strong. You may maintain your current strategy.',
      'Dengeli': 'Balanced',
      'Büyüme odaklı': 'Growth focused',
      'Pozitif': 'Positive',
      'Negatif': 'Negative',
      'Düşük': 'Low',
      'Orta': 'Moderate',
      'Yüksek': 'High',
      'Bugün': 'Today',
      'Dün': 'Yesterday',
      'Risk': 'Risk',
      'Dağılım': 'Allocation',
      'Uyarı': 'Alert',
      'Öneri': 'Recommendation',
      'AI skoru iyileşti': 'AI score improved',
      'AI skoru geriledi': 'AI score declined',
      'Risk azaldı': 'Risk decreased',
      'Risk yükseldi': 'Risk increased',
      'Çeşitlendirme iyileşti': 'Diversification improved',
      'Çeşitlendirme zayıfladı': 'Diversification weakened',
      'AI yeni risk sinyali üretti': 'AI generated a new risk signal',
      'Yeni aksiyon önerisi': 'New action recommendation',
      'Önceki analiz kaydı': 'Previous analysis',
      'AI Score son analize göre sabit kaldı.':
          'AI Score remained unchanged since the last analysis.',
      'Risk seviyesi son analize göre sabit kaldı.':
          'Risk remained unchanged since the last analysis.',
      'Çeşitlendirme son analize göre sabit kaldı.':
          'Diversification remained unchanged since the last analysis.',
    },
    'de': {
      'Tahmini piyasa riski kontrollü bölgede.':
          'Das geschätzte Marktrisiko liegt im kontrollierten Bereich.',
      'Portföyün tahmini likiditesi güçlü.':
          'Die geschätzte Liquidität des Portfolios ist hoch.',
      'Tek pozisyon ağırlığı portföy riskini belirgin artırıyor.':
          'Eine einzelne Position erhöht das Portfoliorisiko deutlich.',
      'En büyük pozisyonun ağırlığını azaltmayı değerlendirin.':
          'Erwägen Sie, das Gewicht der größten Position zu reduzieren.',
      'Portföyü farklı varlık sınıfı, sektör ve para birimlerine yaymayı değerlendirin.':
          'Erwägen Sie eine Streuung über Anlageklassen, Branchen und Währungen.',
      'Portföy dağılımını düzenli aralıklarla gözden geçirin.':
          'Überprüfen Sie die Portfolioaufteilung regelmäßig.',
      'Portföye farklı sektörlerden veya farklı varlık tiplerinden yeni pozisyonlar ekleyin.':
          'Fügen Sie neue Positionen aus verschiedenen Branchen oder Anlageklassen hinzu.',
      'Farklı sektör veya varlık sınıflarından ekleme yaparak riski dağıtmayı değerlendirin.':
          'Erwägen Sie, das Risiko durch weitere Branchen oder Anlageklassen zu streuen.',
      'Daha dengeli veya savunmacı varlıklar eklemeyi değerlendirin.':
          'Erwägen Sie ausgewogenere oder defensivere Anlagen.',
      'Büyüme potansiyelini korurken risk dengesini izlemeye devam edin.':
          'Behalten Sie die Risikobalance im Blick und bewahren Sie zugleich das Wachstumspotenzial.',
      'Portföyünüzü düzenli takip etmeye devam edin.':
          'Überwachen Sie Ihr Portfolio weiterhin regelmäßig.',
      'AI değerlendirmesine göre portföyünüz güçlü durumda. Mevcut stratejinizi koruyabilirsiniz.':
          'Laut KI-Bewertung ist Ihr Portfolio stark. Sie können Ihre aktuelle Strategie beibehalten.',
      'Dengeli': 'Ausgewogen',
      'Büyüme odaklı': 'Wachstumsorientiert',
      'Pozitif': 'Positiv',
      'Negatif': 'Negativ',
      'Düşük': 'Niedrig',
      'Orta': 'Mittel',
      'Yüksek': 'Hoch',
      'Bugün': 'Heute',
      'Dün': 'Gestern',
      'Risk': 'Risiko',
      'Dağılım': 'Verteilung',
      'Uyarı': 'Warnung',
      'Öneri': 'Empfehlung',
      'AI skoru iyileşti': 'KI-Score verbessert',
      'AI skoru geriledi': 'KI-Score gesunken',
      'Risk azaldı': 'Risiko gesunken',
      'Risk yükseldi': 'Risiko gestiegen',
      'Çeşitlendirme iyileşti': 'Diversifikation verbessert',
      'Çeşitlendirme zayıfladı': 'Diversifikation verschlechtert',
      'AI yeni risk sinyali üretti': 'KI hat ein neues Risikosignal erzeugt',
      'Yeni aksiyon önerisi': 'Neue Handlungsempfehlung',
      'Önceki analiz kaydı': 'Vorherige Analyse',
      'AI Score son analize göre sabit kaldı.':
          'Der KI-Score ist seit der letzten Analyse unverändert.',
      'Risk seviyesi son analize göre sabit kaldı.':
          'Das Risiko ist seit der letzten Analyse unverändert.',
      'Çeşitlendirme son analize göre sabit kaldı.':
          'Die Diversifikation ist seit der letzten Analyse unverändert.',
    },
    'fr': {
      'Tahmini piyasa riski kontrollü bölgede.':
          'Le risque de marché estimé se situe dans la zone maîtrisée.',
      'Portföyün tahmini likiditesi güçlü.':
          'La liquidité estimée du portefeuille est élevée.',
      'Tek pozisyon ağırlığı portföy riskini belirgin artırıyor.':
          'Une seule position augmente sensiblement le risque du portefeuille.',
      'En büyük pozisyonun ağırlığını azaltmayı değerlendirin.':
          'Envisagez de réduire le poids de la position la plus importante.',
      'Portföyü farklı varlık sınıfı, sektör ve para birimlerine yaymayı değerlendirin.':
          'Envisagez de diversifier les classes d’actifs, secteurs et devises.',
      'Portföy dağılımını düzenli aralıklarla gözden geçirin.':
          'Réexaminez régulièrement la répartition du portefeuille.',
      'Portföye farklı sektörlerden veya farklı varlık tiplerinden yeni pozisyonlar ekleyin.':
          'Ajoutez de nouvelles positions issues de différents secteurs ou classes d’actifs.',
      'Farklı sektör veya varlık sınıflarından ekleme yaparak riski dağıtmayı değerlendirin.':
          'Envisagez de répartir le risque en ajoutant différents secteurs ou classes d’actifs.',
      'Daha dengeli veya savunmacı varlıklar eklemeyi değerlendirin.':
          'Envisagez d’ajouter des actifs plus équilibrés ou défensifs.',
      'Büyüme potansiyelini korurken risk dengesini izlemeye devam edin.':
          'Continuez à surveiller l’équilibre du risque tout en préservant le potentiel de croissance.',
      'Portföyünüzü düzenli takip etmeye devam edin.':
          'Continuez à suivre régulièrement votre portefeuille.',
      'AI değerlendirmesine göre portföyünüz güçlü durumda. Mevcut stratejinizi koruyabilirsiniz.':
          'Selon l’évaluation de l’IA, votre portefeuille est solide. Vous pouvez conserver votre stratégie actuelle.',
      'Dengeli': 'Équilibré',
      'Büyüme odaklı': 'Axé sur la croissance',
      'Pozitif': 'Positif',
      'Negatif': 'Négatif',
      'Düşük': 'Faible',
      'Orta': 'Modéré',
      'Yüksek': 'Élevé',
      'Bugün': 'Aujourd’hui',
      'Dün': 'Hier',
      'Risk': 'Risque',
      'Dağılım': 'Répartition',
      'Uyarı': 'Alerte',
      'Öneri': 'Recommandation',
      'AI skoru iyileşti': 'Le score IA s’est amélioré',
      'AI skoru geriledi': 'Le score IA a diminué',
      'Risk azaldı': 'Le risque a diminué',
      'Risk yükseldi': 'Le risque a augmenté',
      'Çeşitlendirme iyileşti': 'La diversification s’est améliorée',
      'Çeşitlendirme zayıfladı': 'La diversification s’est affaiblie',
      'AI yeni risk sinyali üretti':
          'L’IA a généré un nouveau signal de risque',
      'Yeni aksiyon önerisi': 'Nouvelle recommandation d’action',
      'Önceki analiz kaydı': 'Analyse précédente',
      'AI Score son analize göre sabit kaldı.':
          'Le score IA est inchangé depuis la dernière analyse.',
      'Risk seviyesi son analize göre sabit kaldı.':
          'Le risque est inchangé depuis la dernière analyse.',
      'Çeşitlendirme son analize göre sabit kaldı.':
          'La diversification est inchangée depuis la dernière analyse.',
    },
    'es': {
      'Tahmini piyasa riski kontrollü bölgede.':
          'El riesgo de mercado estimado se encuentra en una zona controlada.',
      'Portföyün tahmini likiditesi güçlü.':
          'La liquidez estimada del portafolio es sólida.',
      'Tek pozisyon ağırlığı portföy riskini belirgin artırıyor.':
          'Una sola posición está aumentando significativamente el riesgo del portafolio.',
      'En büyük pozisyonun ağırlığını azaltmayı değerlendirin.':
          'Considere reducir el peso de la posición más grande.',
      'Portföyü farklı varlık sınıfı, sektör ve para birimlerine yaymayı değerlendirin.':
          'Considere diversificar entre clases de activos, sectores y divisas.',
      'Portföy dağılımını düzenli aralıklarla gözden geçirin.':
          'Revise periódicamente la distribución del portafolio.',
      'Portföye farklı sektörlerden veya farklı varlık tiplerinden yeni pozisyonlar ekleyin.':
          'Añada nuevas posiciones de distintos sectores o clases de activos.',
      'Farklı sektör veya varlık sınıflarından ekleme yaparak riski dağıtmayı değerlendirin.':
          'Considere repartir el riesgo añadiendo distintos sectores o clases de activos.',
      'Daha dengeli veya savunmacı varlıklar eklemeyi değerlendirin.':
          'Considere añadir activos más equilibrados o defensivos.',
      'Büyüme potansiyelini korurken risk dengesini izlemeye devam edin.':
          'Siga controlando el equilibrio del riesgo mientras mantiene el potencial de crecimiento.',
      'Portföyünüzü düzenli takip etmeye devam edin.':
          'Continúe supervisando su portafolio periódicamente.',
      'AI değerlendirmesine göre portföyünüz güçlü durumda. Mevcut stratejinizi koruyabilirsiniz.':
          'Según la evaluación de la IA, su portafolio es sólido. Puede mantener su estrategia actual.',
      'Dengeli': 'Equilibrado',
      'Büyüme odaklı': 'Orientado al crecimiento',
      'Pozitif': 'Positivo',
      'Negatif': 'Negativo',
      'Düşük': 'Bajo',
      'Orta': 'Moderado',
      'Yüksek': 'Alto',
      'Bugün': 'Hoy',
      'Dün': 'Ayer',
      'Risk': 'Riesgo',
      'Dağılım': 'Distribución',
      'Uyarı': 'Alerta',
      'Öneri': 'Recomendación',
      'AI skoru iyileşti': 'La puntuación de IA mejoró',
      'AI skoru geriledi': 'La puntuación de IA disminuyó',
      'Risk azaldı': 'El riesgo disminuyó',
      'Risk yükseldi': 'El riesgo aumentó',
      'Çeşitlendirme iyileşti': 'La diversificación mejoró',
      'Çeşitlendirme zayıfladı': 'La diversificación se debilitó',
      'AI yeni risk sinyali üretti': 'La IA generó una nueva señal de riesgo',
      'Yeni aksiyon önerisi': 'Nueva recomendación de acción',
      'Önceki analiz kaydı': 'Análisis anterior',
      'AI Score son analize göre sabit kaldı.':
          'La puntuación de IA no cambió desde el último análisis.',
      'Risk seviyesi son analize göre sabit kaldı.':
          'El riesgo no cambió desde el último análisis.',
      'Çeşitlendirme son analize göre sabit kaldı.':
          'La diversificación no cambió desde el último análisis.',
    },
  };

  static final List<_PatternTranslation> _patterns = [
    _PatternTranslation(
      RegExp(
        r'Çeşitlendirme puanınız (\d+)\. Tek bir sektör veya varlık grubuna fazla ağırlık vermiş olabilirsiniz\.',
      ),
      {
        'en': (m) =>
            'Your diversification score is ${m.group(1)}. You may be overly concentrated in a single sector or asset group.',
        'de': (m) =>
            'Ihr Diversifikationswert beträgt ${m.group(1)}. Möglicherweise ist Ihr Portfolio zu stark auf eine Branche oder Anlagegruppe konzentriert.',
        'fr': (m) =>
            'Votre score de diversification est de ${m.group(1)}. Votre portefeuille est peut-être trop concentré sur un seul secteur ou groupe d’actifs.',
        'es': (m) =>
            'Su puntuación de diversificación es ${m.group(1)}. Es posible que su portafolio esté demasiado concentrado en un único sector o grupo de activos.',
      },
    ),
    _PatternTranslation(
      RegExp(
        r'Çeşitlendirme puanınız (\d+)\. Portföyünüz genel olarak dengeli görünüyor\.',
      ),
      {
        'en': (m) =>
            'Your diversification score is ${m.group(1)}. Your portfolio appears generally balanced.',
        'de': (m) =>
            'Ihr Diversifikationswert beträgt ${m.group(1)}. Ihr Portfolio erscheint insgesamt ausgewogen.',
        'fr': (m) =>
            'Votre score de diversification est de ${m.group(1)}. Votre portefeuille semble globalement équilibré.',
        'es': (m) =>
            'Su puntuación de diversificación es ${m.group(1)}. Su portafolio parece equilibrado en general.',
      },
    ),
    _PatternTranslation(
      RegExp(
        r'Risk puanınız (\d+)\. Volatilitesi yüksek varlıkların oranını azaltmayı değerlendirebilirsiniz\.',
      ),
      {
        'en': (m) =>
            'Your risk score is ${m.group(1)}. Consider reducing the share of highly volatile assets.',
        'de': (m) =>
            'Ihr Risikowert beträgt ${m.group(1)}. Erwägen Sie, den Anteil stark volatiler Anlagen zu reduzieren.',
        'fr': (m) =>
            'Votre score de risque est de ${m.group(1)}. Envisagez de réduire la part des actifs très volatils.',
        'es': (m) =>
            'Su puntuación de riesgo es ${m.group(1)}. Considere reducir la proporción de activos muy volátiles.',
      },
    ),
    _PatternTranslation(
      RegExp(
        r'Büyüme puanınız (\d+)\. Uzun vadeli büyüme potansiyeli taşıyan varlıklar incelenebilir\.',
      ),
      {
        'en': (m) =>
            'Your growth score is ${m.group(1)}. Assets with long-term growth potential may be considered.',
        'de': (m) =>
            'Ihr Wachstumswert beträgt ${m.group(1)}. Anlagen mit langfristigem Wachstumspotenzial könnten geprüft werden.',
        'fr': (m) =>
            'Votre score de croissance est de ${m.group(1)}. Des actifs présentant un potentiel de croissance à long terme peuvent être envisagés.',
        'es': (m) =>
            'Su puntuación de crecimiento es ${m.group(1)}. Puede considerar activos con potencial de crecimiento a largo plazo.',
      },
    ),
    _PatternTranslation(
      RegExp(
        r'İstikrar puanınız (\d+)\. Daha istikrarlı varlıklarla portföy dengelenebilir\.',
      ),
      {
        'en': (m) =>
            'Your stability score is ${m.group(1)}. More stable assets could help balance the portfolio.',
        'de': (m) =>
            'Ihr Stabilitätswert beträgt ${m.group(1)}. Stabilere Anlagen könnten das Portfolio ausgleichen.',
        'fr': (m) =>
            'Votre score de stabilité est de ${m.group(1)}. Des actifs plus stables pourraient équilibrer le portefeuille.',
        'es': (m) =>
            'Su puntuación de estabilidad es ${m.group(1)}. Los activos más estables podrían ayudar a equilibrar el portafolio.',
      },
    ),
    _PatternTranslation(
      RegExp(r'AI Score son analize göre ([+-]?\d+) puan değişti\.'),
      {
        'en': (m) =>
            'AI Score changed by ${m.group(1)} points since the last analysis.',
        'de': (m) =>
            'Der KI-Score hat sich seit der letzten Analyse um ${m.group(1)} Punkte verändert.',
        'fr': (m) =>
            'Le score IA a varié de ${m.group(1)} points depuis la dernière analyse.',
        'es': (m) =>
            'La puntuación de IA cambió ${m.group(1)} puntos desde el último análisis.',
      },
    ),
    _PatternTranslation(
      RegExp(r'Risk son analize göre ([+-]?\d+) puan değişti\.'),
      {
        'en': (m) =>
            'Risk changed by ${m.group(1)} points since the last analysis.',
        'de': (m) =>
            'Das Risiko hat sich seit der letzten Analyse um ${m.group(1)} Punkte verändert.',
        'fr': (m) =>
            'Le risque a varié de ${m.group(1)} points depuis la dernière analyse.',
        'es': (m) =>
            'El riesgo cambió ${m.group(1)} puntos desde el último análisis.',
      },
    ),
    _PatternTranslation(
      RegExp(r'Çeşitlendirme son analize göre ([+-]?\d+) puan değişti\.'),
      {
        'en': (m) =>
            'Diversification changed by ${m.group(1)} points since the last analysis.',
        'de': (m) =>
            'Die Diversifikation hat sich seit der letzten Analyse um ${m.group(1)} Punkte verändert.',
        'fr': (m) =>
            'La diversification a varié de ${m.group(1)} points depuis la dernière analyse.',
        'es': (m) =>
            'La diversificación cambió ${m.group(1)} puntos desde el último análisis.',
      },
    ),
  ];
}

typedef _MatchTranslator = String Function(RegExpMatch match);

class _PatternTranslation {
  const _PatternTranslation(this.pattern, this.translators);

  final RegExp pattern;
  final Map<String, _MatchTranslator> translators;

  String translate(String language, RegExpMatch match) =>
      translators[language]?.call(match) ?? match.group(0)!;
}
