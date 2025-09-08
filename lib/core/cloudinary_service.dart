// lib/core/cloudinary_service.dart
import '../models/audio_item.dart';

class CloudinaryService {
  final String cloudName = "di44pq4q0"; // Your Cloudinary cloud name

  /// --- Manual static lists with title + artist + url ---
  /// Replace with your actual uploaded Cloudinary audio links.

  final List<AudioItem> _naats = [
    
    AudioItem(
      title: "Qasida Burda Shareef",
      artist: "Sami Yusuf",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1757354348/qasida-burda-shareef_dwnops.mp3",
      type: AudioType.Naat,
    ),
    AudioItem(
      title: "Faslon Ko Takalluf",
      artist: "Muhammad Saqlain Rasheed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220607/faslon-ko-takkaluf_twdvon.mp3",
      type: AudioType.Naat,
    ),
    AudioItem(
      title: "Samaa Hai Noor Ka",
      artist: "Muhammad Saqlain Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220606/samaa-hai-noor-ka_jtgf4n.mp3",
      type: AudioType.Naat,
    ),
    AudioItem(
      title: "Ya Nabi Ya Nabi",
      artist: "Muhammad Naveed Tahir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220604/ya-nabi-ya-nabi_nmszkw.mp3",
      type: AudioType.Naat,
    ),

    AudioItem(
      title: "Bay Khud Kiye Dete Hain",
      artist: "Ahsan Raza Qadri ",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220380/bay-khud-kiye-dete-hain_zq7qsf.mp3",
      type: AudioType.Naat,
    ),
   
     AudioItem(
      title: " Sarkar Ka Deedar Hai",
      artist: "Faheem Qadri Attari",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220406/sarkar-ka-deedar-hai_j3sk98.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Khatme Rusul Khairul Bashar",
      artist: "Muhammad Shahid Qadri ",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220603/khatme-rusul-khairul-bashar_dndlxt.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Aye Hasnain Ke Nana",
      artist: "Nain Fatima",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220594/aye-hasnain-ke-nana_ums87y.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Rabi Ul Awal Naat",
      artist: "Muhammad Kashan Madni",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220577/rabi-ul-awal-naat_nrbb8p.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Lajpal Nabi Meray",
      artist: "Muhammad Hasnain Attari",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220561/lajpal-nabi-meray_ws01uu.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Main Ne Jab Apki Dehleez",
      artist: "Muhammad Faizan Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220553/main-ne-jab-apki-dehleez_gfclrn.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Tajdar E Haram",
      artist: "Mubashir Hassan Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220548/tajdar-e-haram_dh291w.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Aankhon Ka Tara nam E Muhammad",
      artist: "Muhammad Ahmed Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220542/aankhon-ka-tara_nam-e-muhammad_qkuebf.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Khuda Ka Fazal",
      artist: "Mudassir Ul Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220529/khuda-ka-fazal_j3z0r2.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Gunahon Se Bhara Daman",
      artist: "Mubashir Hassan Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220525/gunahon-se-bhara-daman_y5wgrg.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Sarkar Ki Batein",
      artist: "Muhammad Abdullah Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220518/sarkar-ki-batein_o5swuw.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Woh Mera Nabi Hai",
      artist: "Meem Sisters",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220516/woh-mera-nabi-hai_q72bhj.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Madine Diyan Pak Galiyan",
      artist: "Mateen Soharwardi ",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220515/madine-diyan-pak-galiyan_nkfwwd.mp3",
      type: AudioType.Naat,
    ),
      AudioItem(
      title: "Moulana Ya Nabi",
      artist: "Mudassir Hussain Hazoori",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220515/moulana-ya-nabi_vmqeus.mp3",
      type: AudioType.Naat,
    ),
      AudioItem(
      title: "Shah E Medina",
      artist: "Huda Sisters",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220462/shah-e-medina_psioty.mp3",
      type: AudioType.Naat,
    ),
      AudioItem(
      title: "Pukaro Ya Rasool Allah",
      artist: "Hasnain Ali Attari",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220458/pukaro-ya-rasool-allah_zce4cd.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Ya Muhammad Main Kehta Raha",
      artist: " Iqra Raheel",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220452/ya-muhammad-main-kehta-raha_emzwqi.mp3",
      type: AudioType.Naat,
    ),
      AudioItem(
      title: "Noor Wala Aya Hai",
      artist: "Marhaba Sisters",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220450/noor-wala-aya-hai_yjogpv.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Aao Manayen Jashne Nabi",
      artist: "Aayat Arif ",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220436/aao-manayen-jashne-nabi_zjyudu.mp3",
      type: AudioType.Naat,
    ),
      AudioItem(
      title: "Aye Sabz Gumbad Wale",
      artist: "Hiba Muzammil Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220428/aye-sabz-gumbad-wale_dgcaan.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Jashne Amad E Rasool",
      artist: "Hafiz Qamar Zaman",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220400/jashne-amad-e-rasool_xhuu1s.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Lajpal Madine Walrya",
      artist: "Ghulam Abbas",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220376/lajpal-madine-walrya_hgr2ju.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Sab Nazare Huzroor Ap Ke Hein",
      artist: "Hafiz Asad Ali Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220377/sab-nazare-huzroor-ap-ke-hein_rtl8ts.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Ya Nabi Nazr E Karam",
      artist: "Al Syed Moeed Masood",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220399/ya-nabi-nazr-e-karam_sjov4z.mp3",
      type: AudioType.Naat,
    ),

      AudioItem(
      title: "Main Tou Ummati Hoon",
      artist: "Ajwa Baloch",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756220371/main-tou-ummati-hoon_rxtube.mp3",
      type: AudioType.Naat,
    ),
  ];


// <-------------------------------- HAMD PART ---------------------------------->

  final List<AudioItem> _hamds = [
    AudioItem(
      title: "Asma Ul Husna 99 Names Of Allah",
      artist: "Muhammad Anas Nazeer",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327591/asma-ul-husna-99-names-of-allah_oclbml.mp3",
      type: AudioType.Hamd,
    ),
    AudioItem(
      title: "Mera Dil Badal Dy",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330102/mera-dil-badal-da_jngfdq.mp3",
      type: AudioType.Hamd,
    ),
   
     AudioItem(
      title: "Allah Allah Allah",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330109/allah-allah-allah_tpns3r.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Kabhy ki Ronaq",
      artist: "Qwais Qadari",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327577/kabikironakkbokamanzar_od78yv.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Rehman Ya Reman",
      artist: "Rashid Al Afsay",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327562/Rehman_Ya_Rehman_j9fbee.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Naa Tera Khuda koi Aur Hai",
      artist: "Najam Sheraz",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327611/Na_Tera_Khuda_koi_Aur_Hai_Na_Mera_Khuda_Koi_Aur_Hai_d7oupw.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Karam Mangta Hoon",
      artist: "Amjad Sabri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327567/karamMangtaHoon_nbaozf.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Yeh Zameen O Aasman",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330099/yeh-zameen-o-aasman_ljhnhr.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Ae Allah tu hi Atta",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330108/ae-allah-tu-hi-ata_lofuh1.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Allah Allah Hoo La Ilaha",
      artist: "Hooria Faheem Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327518/ALLAH_ALLAH_HO_LA_ILAHA_ILLAH_HO_By_Hooria_fahim_qadri_fmvsgp.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Raab E Konain ",
      artist: "Abid Rauf Qadari",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327567/Rabekonainmeredilkidowain_uqsti8.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Woh Maakah Yaad Aata Hai",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327598/MakkahYadAtaHai_lddk12.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "La Makan Allah",
      artist: "Junaid Jamshed",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330088/LaMakaanAllah_dnzvho.mp3",
      type: AudioType.Hamd,
    ),
    
    AudioItem(
      title: "Madad Kar Meri Do Jahano ke Malik",
      artist: "Kaleem Waris Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327522/Madad-ker-meri-do-jahano-ke-malik_zazhy5.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Koi Tou Hai Jo Nizam e Hasti",
      artist: "Muzaffar Warsi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327508/Hamd-KoiTouHaiJoNizameHastiChalaRahaHaibyMuzaffarWarsi_djgfya.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Allah hu Jalla Jalaluhu",
      artist: "Qari Zubaid Rasool",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327492/allahhujallajalaluhu_tvuwgd.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Haq La ilaha Illallah",
      artist: "Mehmood ul Hassan Ashrafi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327515/Haq_La_lillah_by_Mehmood_ul_hassan_ashrafi_vchxu9.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Lab Pe Aati Hai Dua",
      artist: "Ayesha Basit",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327467/LabPeAtiHaiDua_otfmln.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Allah hu Heart",
      artist: "Rizwan Ahmed Mughal",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327413/audio_gznb7h.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Har Khata Pey sharamsar Hoon",
      artist: "Jawad Raza Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327371/her-khata-per-sharmsar-hoon-mein_ifgw0o.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Kab Gunahoon se Kinara",
      artist: "Hooria Faheem Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327480/Kab_Gunahon_Say_Kinara_wy6cvg.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Yun Labon Per Hai",
      artist: "Syed Manzoor Ul Kounain Shah",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327452/Yun_labhun_par_hai_Hamd_by_Manzoor_ul_konain_Shah_ufutno.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Yahan Bhi Tu Wahan Bhi",
      artist: "Humaira Naseem",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327477/YahanBhiTu_x7hqrc.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Ya Rabbe Mustafa",
      artist: "Hafiz Tahir Qadri",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756330126/audio1582963717_nc4035.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Ya Rab Meri Soi Hui Taqdeer Jaga De",
      artist: "Qari Waheed Zafar Qasmi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327460/audio_2_anv8zf.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Ashraqat Nafsi",
      artist: "Ahmed Bukhatir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327409/audio_3_pws2tm.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Jo Teri Sanaa Mein Naa Ho Fanaa",
      artist: "Muzaffar Warsi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327441/JoTeriSanaMein_uokldg.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Allah Hu Allah Hu",
      artist: "Mahboob Ahmad Hamdani",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327375/audio_4_cbm91a.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Lailaha illallah",
      artist: "Syed Khalid Hussain Shah",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327419/KalmaSharif_kbfj6q.mp3",
      type: AudioType.Hamd,
    ),

    AudioItem(
      title: "Aankh Uthay Tere Liye",
      artist: "Qari Waheed Zafar Qasmi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756327410/audio_5_ieafyy.mp3",
      type: AudioType.Hamd,
    ),



  ];



//  <---------------------------------- Nohay Part ---------------------------->


  final List<AudioItem> _nohay = [

    AudioItem(
      title: "Har Dam Nara",
      artist: "Ali Shanawar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475411/Har_Dam_Nara_fh8xvx.mp3",
       type: AudioType.Nohay,
    ),

    AudioItem(
      title: "Bhaiya Abbass",
      artist: "Ali Shanawar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475386/Bhaiya_Abbas_lzf3pe.mp3",
       type: AudioType.Nohay,
    ),


     AudioItem(
      title: "Labbaik Ya Abbas",
      artist: "Ali Jee",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475402/Labbaik_Ya_Abbas_to5g7z.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Manam Ali Akbar",
      artist: "Ali Jee",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475378/Manam_Ali_Akbar_ujqfjq.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Zamana Tumhara Ya Hussain",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475357/Zamana_Tumhara_Ya_Hussain_ufqjz3.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Hassan Imam E Hassan",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475358/Hassan_Imam_E_Hassan_vdtlv3.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Akhri Sajda",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475391/Akhri_Sajda_kg6fjp.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Roz E Ashura",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475342/Roz_E_Ashura_onthru.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Zinda Rahey Abbas",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475328/Zinda_Rahey_Abbas_hndrza.mp3",
       type: AudioType.Nohay,
    ),


     AudioItem(
      title: "Karbobala Naseeb Se Jana Naseeb Ho",
      artist: "Mir Hasan Mir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475289/Karbobala_Naseeb_Se_Jana_Naseeb_Ho_zs6ubb.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Ali Akber Ki Azaan",
      artist: "Mir Hasan Mir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475283/Ali_Akber_Ki_Azaan_foiuyh.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Baba Main Sakina",
      artist: "unknown",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475365/Baba_Main_Sakina_vikwqv.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Sughra Tere Kunbay Di",
      artist: "Farhan Ali Waris",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475273/Sughra_Tere_Kunbay_Di_r70au6.mp3",
       type: AudioType.Nohay,
    ),
     AudioItem(
      title: "Abbas Ka Nara",
      artist: "Nadeem Raza Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475294/Abbas_Ka_Nara_xhkeh1.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Syed Badshah",
      artist: "Nadeem Raza Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475229/Syed_Badshah_ay1zzg.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Mera Mazloom Hussain",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475190/Mera_Mazloom_Hussain_zzjaoz.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Mera Maula Ali",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475180/Mera_Maula_Ali_n8c18d.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Habib Aa Jao",
      artist: "Mir Hasan Mir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756474996/01-Habib-Aa-Jao-ea39d0_nrqurv.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "SALAM AEY AASHIQAN E HUSSAIN",
      artist: "Ali Safdar Rizvi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475035/SALAM_AEY_AASHIQAN_E_HUSSAIN_yrg3am.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Mah e Muharram",
      artist: "Mir Hasan Mir",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475072/Mah_e_Muharram_pjfonr.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Jhoola Mola Ali Asghar",
      artist: "Shahid Hussain Baltistani",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475269/Jhoola_Mola_Ali_Asghar_sn0s4v.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Haye Ghazi Jundiyan Mar Gaiyan",
      artist: "Shahid Hussain Baltistani",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475212/Haye_Ghazi_Jundiyan_Mar_Gaiyan_neo9du.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Ali AS Rehbar",
      artist: "Irfan Haider Rizvi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475154/Ali_AS_Rehbar_rxow2j.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Mere Bhai Abbas",
      artist: "Irfan Haider Rizvi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475156/Mere_Bhai_Abbas_n160s5.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Jana Hai Karbala",
      artist: "Ali Shanawar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475110/Jana_Hai_Karbala_dbwkif.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Zuljanah",
      artist: "Shahid Baltistani",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475180/Zuljanah_vbgz88.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Alam Bardar",
      artist: "Nadeem Sarwar",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475078/Alam_Bardar_mpxghh.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Sham E Gharbaeen",
      artist: "Farhan Ali Waris",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475184/Sham_E_Gharbaeen_gqkk2n.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Dil Mai Karbala Hai",
      artist: "Mesum Abbas",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475088/Dil_Mai_Karbala_Hai_xg0ugx.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Mere Naseeb Main Karbala",
      artist: "Raza Abbas Zaidi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475077/Mere_Naseeb_Main_Karbala_suycpi.mp3",
       type: AudioType.Nohay,
    ),

     AudioItem(
      title: "Bibi Zehra Ye Dua Hai",
      artist: "Irfan Haider Rizvi",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756475007/Bibi_Zehra_Ye_Dua_Hai_yei7of.mp3",
       type: AudioType.Nohay,
    ),


  ];




//  <--------------------------------------- Qawwali part ------------------------->


  final List<AudioItem> _qawwalis = [
    AudioItem(
      title: "Noor E Khuda Hai",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756498022/noor-e-khuda-hai_spvcvs.mp3",
       type: AudioType.Qawwali,
    ),

 
     AudioItem(
      title: "Shah E Mardan Ali ",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496880/shah-e-mardan-ali-remix_svtrlw.mp3",
      type: AudioType.Qawwali,
    ),


     AudioItem(
      title: "Shahbaaz Qalandar",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496950/shahbaaz-qalandar_xhs3jc.mp3",
      type: AudioType.Qawwali,
    ),

 AudioItem(
      title: "Dam Mast Qalandar",
      artist: "Sami Yusuf",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496860/Mast-Qalandar-by-Sami-Yusuf-Live-in-London_n9gi7m.mp3",
      type: AudioType.Qawwali,
    ),

       AudioItem(
      title: "Jani Door Gaye",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496950/jani-door-gaye_pddywb.mp4",
      type: AudioType.Qawwali,
    ),

 AudioItem(
      title: "Allah Hoo Allah Hoo",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496964/allah-hoo-allah-hoo_rsp2im.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Is Karam Ka Karoon Shukar Kaise Ada",
      artist: "Shahid Baltistani",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496801/is-karam-ka-karoon-shukar-kaise-ada_xq1zhm.mp4",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Lal Meri Pat Rakhiyo Bhala",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496922/lal-meri-pat-rakhiyo-bhala_lm4fuq.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Allah Muhammad Char Yaar",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496937/allah-muhammad-char-yaar_sb4z7l.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Yeh Sab Tumhara Karam Hai Aaqa",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496784/yeh-sab-tumhara-karam-hai-aqa_peidrn.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Nara E Mastana",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496770/nara-e-mastana_fjbq8l.mp4",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Balaghal Ula Be Kamalihi",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496833/balaghal-ula-be-kamalihi_op2yeu.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Meri Rooh Wich Wasda Lal Sakhi",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496764/meri-rooh-wich-wasda-lal-sakhi_o6qfpo.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Faryad",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496783/faryad_vxdmwg.mp3",
      type: AudioType.Qawwali,
    ),

 AudioItem(
      title: "Ghoom Charakhra",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496751/ghoom-charakhra_ylvfrp.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Jag Ute Mola Hussain Aa Gaye",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496763/jag-ute-mola-hussain-aa-gaye_x3uhut.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Saleh Alaa",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496706/saleh-alaa_o5vk1g.mp4",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Chaap Tilak",
      artist: "Nisar Ahmed Marfani ",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496669/chaap-tilak_qcrs6f.mp4",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Pardadari",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496690/pardadari_e84bfe.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Prem Piyala",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496654/prem-piyala_aqluke.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Tera Faqeer Houn Maula",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496624/tera-faqeer-houn-maula_r5t3pw.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Daman Lagian Moula Main Toh Teri Aan",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496586/daman-lagian-moula-main-toh-teri-aan_bwhw9r.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Main Janu Mera Khuda Jaane",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496554/are-logo-tumhara-kya-main-janu-mera-khuda-jaane_ixrmg7.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Aaqa",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496652/aaqa_y1tsqq.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Kamli Wale Muhammad",
      artist: "Nusrat Fateh Ali Khan",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496686/kamli-wale-muhammad_kazzkp.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Tajdar E Haram",
      artist: "Atif Aslam",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496614/tajdar-e-haram_cn8jyk.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Othy Amlan Dy Hony Nay Nabary",
      artist: "unknown",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496908/othy-amlan-dy-hony-nay-nabary_ocngc6.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Parhna Qaseeda",
      artist: "Abida Parveen",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496533/parhna-qaseeda_u0disy.mp3",
      type: AudioType.Qawwali,
    ),
 AudioItem(
      title: "Ya Hayyu Ya Qayyum",
      artist: "Sami Yusuf",
      url: "https://res.cloudinary.com/di44pq4q0/video/upload/v1756496524/Ya-Hayyu-Ya-Qayyum-by-Sami-Yusuf_1_qrmxkk.mp3",
      type: AudioType.Qawwali,
    ),


  ];

  /// --- Fetch methods ---
  Future<List<AudioItem>> fetchNaats() async => _naats;
  Future<List<AudioItem>> fetchHamds() async => _hamds;
  Future<List<AudioItem>> fetchNohay() async => _nohay;
  Future<List<AudioItem>> fetchQawwalis() async => _qawwalis;
}
