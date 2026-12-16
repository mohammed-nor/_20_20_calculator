class Subject {
  final String nameAr;
  final String nameFr;
  final double coefficient;

  const Subject({
    required this.nameAr,
    required this.nameFr,
    required this.coefficient,
  });
}

class Branch {
  final String id;
  final String nameAr;
  final String nameFr;
  final List<Subject> subjects;

  const Branch({
    required this.id,
    required this.nameAr,
    required this.nameFr,
    required this.subjects,
  });
}

class AcademicYear {
  final String id;
  final String nameAr;
  final String nameFr;
  final List<Branch> branches;
  final bool isBacFinalYear;
  final bool isCollegeExamYear;

  const AcademicYear({
    required this.id,
    required this.nameAr,
    required this.nameFr,
    required this.branches,
    this.isBacFinalYear = false,
    this.isCollegeExamYear = false,
  });
}

class MoroccanCurriculumData {
  // Collège Data
  static final List<AcademicYear> collegeYears = [
    AcademicYear(
      id: '1ac',
      nameAr: 'السنة الأولى إعدادي (1AC)',
      nameFr: '1ère Année Collège',
      branches: [
        Branch(
          id: '1ac_general',
          nameAr: 'عام / دولي (BIOF)',
          nameFr: 'Général / BIOF',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة الأجنبية الثانية (الإنجليزية)',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الإعلاميات',
              nameFr: 'Informatique',
              coefficient: 1,
            ),
            Subject(
              nameAr: 'التكنولوجيا / التربية الأسرية',
              nameFr: 'Technologie',
              coefficient: 1,
            ),
          ],
        ),
      ],
    ),
    AcademicYear(
      id: '2ac',
      nameAr: 'السنة الثانية إعدادي (2AC)',
      nameFr: '2ème Année Collège',
      branches: [
        Branch(
          id: '2ac_general',
          nameAr: 'عام / دولي (BIOF)',
          nameFr: 'Général / BIOF',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة الأجنبية الثانية (الإنجليزية)',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الإعلاميات',
              nameFr: 'Informatique',
              coefficient: 1,
            ),
            Subject(
              nameAr: 'التكنولوجيا',
              nameFr: 'Technologie',
              coefficient: 1,
            ),
          ],
        ),
      ],
    ),
    AcademicYear(
      id: '3ac',
      nameAr: 'السنة الثالثة إعدادي (3AC - الشهادة)',
      nameFr: '3ème Année Collège (Brevet)',
      isCollegeExamYear: true,
      branches: [
        Branch(
          id: '3ac_general',
          nameAr: 'مسلك عام / دولي (الامتحان الموحد)',
          nameFr: 'Général / BIOF (Examen Brevet)',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 2,
            ),
          ],
        ),
      ],
    ),
  ];

  // Lycée Data
  static final List<AcademicYear> lyceeYears = [
    AcademicYear(
      id: 'tc',
      nameAr: 'الجذع المشترك (TC)',
      nameFr: 'Tronc Commun',
      branches: [
        Branch(
          id: 'tc_sc',
          nameAr: 'جذع مشترك علمي (Sciences)',
          nameFr: 'TC Sciences',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Langue Anglaise',
              coefficient: 2,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الإعلاميات',
              nameFr: 'Informatique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: 'tc_let',
          nameAr: 'جذع مشترك آداب وعلوم إنسانية',
          nameFr: 'TC Lettres & Sciences Humaines',
          subjects: const [
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Langue Anglaise',
              coefficient: 3,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الإعلاميات',
              nameFr: 'Informatique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: 'tc_tech',
          nameAr: 'جذع مشترك تكنولوجي',
          nameFr: 'TC Technologique',
          subjects: const [
            Subject(
              nameAr: 'العلوم المهندس',
              nameFr: 'Sciences de l\'Ingénieur',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية',
              nameFr: 'Langue Française',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Langue Anglaise',
              coefficient: 2,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية الإسلامية',
              nameFr: 'Éducation Islamique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الإعلاميات',
              nameFr: 'Informatique',
              coefficient: 2,
            ),
          ],
        ),
      ],
    ),
    AcademicYear(
      id: '1bac',
      nameAr: 'الأولى بكالوريا (1Bac - الجهوي)',
      nameFr: '1ère Année Bac',
      branches: [
        Branch(
          id: '1bac_sc_exp',
          nameAr: 'علوم تجريبية (Sciences Exp)',
          nameFr: '1Bac Sc. Expérimentales',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 5,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية (الجهوي)',
              nameFr: 'Français (Régional)',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'التربية الإسلامية (الجهوي)',
              nameFr: 'Éduc. Islamique (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات (الجهوي)',
              nameFr: 'Hist-Géo (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة العربية (الجهوي)',
              nameFr: 'Arabe (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '1bac_sc_math',
          nameAr: 'علوم رياضية (Sciences Math)',
          nameFr: '1Bac Sc. Mathématiques',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 9,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض / المهندس',
              nameFr: 'SVT / Ingénieur',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية (الجهوي)',
              nameFr: 'Français (Régional)',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'التربية الإسلامية (الجهوي)',
              nameFr: 'Éduc. Islamique (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'الاجتماعيات (الجهوي)',
              nameFr: 'Hist-Géo (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة العربية (الجهوي)',
              nameFr: 'Arabe (Régional)',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '1bac_lettres',
          nameAr: 'آداب وعلوم إنسانية',
          nameFr: '1Bac Lettres & Sc. Humaines',
          subjects: const [
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الفرنسية (الجهوي)',
              nameFr: 'Français (Régional)',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الأجنبية الثانية (الجهوي)',
              nameFr: 'Anglais (Régional)',
              coefficient: 3,
            ),
            Subject(
              nameAr: 'الرياضيات (الجهوي)',
              nameFr: 'Maths (Régional)',
              coefficient: 1,
            ),
            Subject(
              nameAr: 'التربية الإسلامية (الجهوي)',
              nameFr: 'Éduc. Islamique (Régional)',
              coefficient: 2,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
      ],
    ),
    AcademicYear(
      id: '2bac',
      nameAr: 'الثانية بكالوريا (2Bac - الوطني)',
      nameFr: '2ème Année Bac',
      isBacFinalYear: true,
      branches: [
        Branch(
          id: '2bac_pc',
          nameAr: 'علوم فيزيائية (PC)',
          nameFr: 'Physique-Chimie',
          subjects: const [
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 5,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '2bac_svt',
          nameAr: 'علوم الحياة والأرض (SVT)',
          nameFr: 'Sciences de la Vie et de la Terre',
          subjects: const [
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 5,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '2bac_sma',
          nameAr: 'علوم رياضية أ (Sc Math A)',
          nameFr: 'Sciences Mathématiques A',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 9,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'علوم الحياة والأرض',
              nameFr: 'SVT',
              coefficient: 3,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '2bac_smb',
          nameAr: 'علوم رياضية ب (Sc Math B)',
          nameFr: 'Sciences Mathématiques B',
          subjects: const [
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 9,
            ),
            Subject(
              nameAr: 'الفيزياء والكيمياء',
              nameFr: 'Physique-Chimie',
              coefficient: 7,
            ),
            Subject(
              nameAr: 'علوم المهندس',
              nameFr: 'Sciences de l\'Ingénieur',
              coefficient: 3,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '2bac_eco',
          nameAr: 'علوم اقتصادية (Sciences Éco)',
          nameFr: 'Sciences Économiques',
          subjects: const [
            Subject(
              nameAr: 'المحاسبة والتنظيم المقالاتي',
              nameFr: 'Comptabilité & Orga',
              coefficient: 6,
            ),
            Subject(
              nameAr: 'الاقتصاد العام والإحصاء',
              nameFr: 'Économie Générale',
              coefficient: 6,
            ),
            Subject(
              nameAr: 'الرياضيات',
              nameFr: 'Mathématiques',
              coefficient: 4,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 2),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 2,
            ),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
        Branch(
          id: '2bac_lettres',
          nameAr: 'آداب (Lettres)',
          nameFr: 'Lettres',
          subjects: const [
            Subject(
              nameAr: 'اللغة العربية',
              nameFr: 'Langue Arabe',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'الاجتماعيات',
              nameFr: 'Histoire-Géographie',
              coefficient: 4,
            ),
            Subject(
              nameAr: 'اللغة الإنجليزية',
              nameFr: 'Anglais',
              coefficient: 4,
            ),
            Subject(nameAr: 'الفلسفة', nameFr: 'Philosophie', coefficient: 4),
            Subject(
              nameAr: 'التربية البدنية',
              nameFr: 'Éducation Physique',
              coefficient: 2,
            ),
          ],
        ),
      ],
    ),
  ];
}
