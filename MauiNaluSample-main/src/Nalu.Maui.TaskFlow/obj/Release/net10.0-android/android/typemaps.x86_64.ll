; ModuleID = 'typemaps.x86_64.ll'
source_filename = "typemaps.x86_64.ll"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-android21"

%struct.TypeMapJava = type {
	i32, ; uint32_t module_index
	i32, ; uint32_t type_token_id
	i32 ; uint32_t java_name_index
}

%struct.TypeMapModule = type {
	[16 x i8], ; uint8_t module_uuid[16]
	i32, ; uint32_t entry_count
	i32, ; uint32_t duplicate_count
	ptr, ; TypeMapModuleEntry map
	ptr, ; TypeMapModuleEntry duplicate_map
	ptr, ; char* assembly_name
	ptr, ; MonoImage image
	i32, ; uint32_t java_name_width
	ptr ; uint8_t java_map
}

%struct.TypeMapModuleEntry = type {
	i32, ; uint32_t type_token_id
	i32 ; uint32_t java_map_index
}

@map_module_count = dso_local local_unnamed_addr constant i32 44, align 4

@java_type_count = dso_local local_unnamed_addr constant i32 1333, align 4

; Managed modules map
@map_modules = dso_local local_unnamed_addr global [44 x %struct.TypeMapModule] [
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x07, i8 u0x34, i8 u0x93, i8 u0x9c, i8 u0x29, i8 u0x73, i8 u0x92, i8 u0x49, i8 u0xae, i8 u0xfd, i8 u0x5c, i8 u0xe9, i8 u0x6f, i8 u0x54, i8 u0xf2, i8 u0x0c ], ; module_uuid: 9c933407-7329-4992-aefd-5ce96f54f20c
		i32 19, ; uint32_t entry_count
		i32 8, ; uint32_t duplicate_count
		ptr @module0_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module0_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.0_assembly_name, ; assembly_name: Xamarin.AndroidX.Activity
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 0
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x15, i8 u0x7a, i8 u0xb4, i8 u0xcc, i8 u0x7a, i8 u0xb7, i8 u0x81, i8 u0x45, i8 u0xa3, i8 u0x9c, i8 u0xe5, i8 u0x14, i8 u0xbc, i8 u0xd7, i8 u0x89, i8 u0x0e ], ; module_uuid: ccb47a15-b77a-4581-a39c-e514bcd7890e
		i32 3, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module1_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.1_assembly_name, ; assembly_name: Xamarin.AndroidX.Navigation.Fragment
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 1
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x1b, i8 u0x6e, i8 u0xf3, i8 u0x4b, i8 u0x66, i8 u0x9c, i8 u0x72, i8 u0x40, i8 u0xb7, i8 u0x35, i8 u0x16, i8 u0xa7, i8 u0x45, i8 u0xe0, i8 u0xd0, i8 u0x46 ], ; module_uuid: 4bf36e1b-9c66-4072-b735-16a745e0d046
		i32 17, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module2_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module2_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.2_assembly_name, ; assembly_name: Xamarin.AndroidX.Navigation.Common.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 2
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x1c, i8 u0x9c, i8 u0x77, i8 u0x5e, i8 u0x6a, i8 u0x9a, i8 u0x38, i8 u0x44, i8 u0x84, i8 u0x40, i8 u0xf5, i8 u0x34, i8 u0xaf, i8 u0xc0, i8 u0x00, i8 u0x2a ], ; module_uuid: 5e779c1c-9a6a-4438-8440-f534afc0002a
		i32 4, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module3_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module3_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.3_assembly_name, ; assembly_name: Xamarin.AndroidX.SwipeRefreshLayout
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 3
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x1d, i8 u0x16, i8 u0xc8, i8 u0xc2, i8 u0x5b, i8 u0x7f, i8 u0x5a, i8 u0x4e, i8 u0xa8, i8 u0x7b, i8 u0xbd, i8 u0xac, i8 u0x50, i8 u0xd6, i8 u0x43, i8 u0xae ], ; module_uuid: c2c8161d-7f5b-4e5a-a87b-bdac50d643ae
		i32 4, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module4_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module4_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.4_assembly_name, ; assembly_name: Xamarin.AndroidX.Navigation.UI
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 4
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x23, i8 u0x35, i8 u0x01, i8 u0xbd, i8 u0x57, i8 u0x5d, i8 u0xb2, i8 u0x43, i8 u0x8f, i8 u0xa9, i8 u0x43, i8 u0x77, i8 u0x25, i8 u0xbb, i8 u0x46, i8 u0x68 ], ; module_uuid: bd013523-5d57-43b2-8fa9-437725bb4668
		i32 1, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module5_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module5_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.5_assembly_name, ; assembly_name: Xamarin.AndroidX.CursorAdapter
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 5
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x24, i8 u0x21, i8 u0x77, i8 u0xc0, i8 u0xea, i8 u0x15, i8 u0x30, i8 u0x4c, i8 u0x82, i8 u0x0f, i8 u0xfd, i8 u0x44, i8 u0x0f, i8 u0x7c, i8 u0xa5, i8 u0xd6 ], ; module_uuid: c0772124-15ea-4c30-820f-fd440f7ca5d6
		i32 9, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module6_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module6_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.6_assembly_name, ; assembly_name: Xamarin.AndroidX.Lifecycle.ViewModel.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 6
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x2b, i8 u0xb0, i8 u0xe7, i8 u0x47, i8 u0x34, i8 u0x3a, i8 u0x96, i8 u0x46, i8 u0x96, i8 u0xaf, i8 u0x19, i8 u0x9a, i8 u0xca, i8 u0xb2, i8 u0xc9, i8 u0xf6 ], ; module_uuid: 47e7b02b-3a34-4696-96af-199acab2c9f6
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module7_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.7_assembly_name, ; assembly_name: Xamarin.AndroidX.CardView
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 7
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x2d, i8 u0xc9, i8 u0xf6, i8 u0xbd, i8 u0x6c, i8 u0x57, i8 u0x7f, i8 u0x4e, i8 u0xbe, i8 u0x89, i8 u0x6a, i8 u0xc9, i8 u0x11, i8 u0xc1, i8 u0xca, i8 u0x9d ], ; module_uuid: bdf6c92d-576c-4e7f-be89-6ac911c1ca9d
		i32 545, ; uint32_t entry_count
		i32 233, ; uint32_t duplicate_count
		ptr @module8_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module8_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.8_assembly_name, ; assembly_name: Mono.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 8
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x33, i8 u0x24, i8 u0x46, i8 u0xea, i8 u0x2d, i8 u0xd5, i8 u0x52, i8 u0x43, i8 u0xbd, i8 u0x7e, i8 u0xc7, i8 u0x9d, i8 u0xaf, i8 u0xe0, i8 u0xca, i8 u0x40 ], ; module_uuid: ea462433-d52d-4352-bd7e-c79dafe0ca40
		i32 31, ; uint32_t entry_count
		i32 8, ; uint32_t duplicate_count
		ptr @module9_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module9_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.9_assembly_name, ; assembly_name: Xamarin.AndroidX.ConstraintLayout
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 9
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x36, i8 u0x1d, i8 u0xbf, i8 u0xd7, i8 u0xfb, i8 u0xbe, i8 u0xcb, i8 u0x45, i8 u0x83, i8 u0x1c, i8 u0x50, i8 u0x9e, i8 u0x24, i8 u0x35, i8 u0xb2, i8 u0x51 ], ; module_uuid: d7bf1d36-befb-45cb-831c-509e2435b251
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module10_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.10_assembly_name, ; assembly_name: Microsoft.Maui.Graphics
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 10
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x3e, i8 u0xb1, i8 u0x55, i8 u0x7b, i8 u0xea, i8 u0xcf, i8 u0xc9, i8 u0x4b, i8 u0x8a, i8 u0xfe, i8 u0xf2, i8 u0xc5, i8 u0xae, i8 u0x4e, i8 u0xae, i8 u0x78 ], ; module_uuid: 7b55b13e-cfea-4bc9-8afe-f2c5ae4eae78
		i32 9, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module11_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.11_assembly_name, ; assembly_name: Microsoft.Maui.Essentials
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 11
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x43, i8 u0x74, i8 u0x4a, i8 u0xdb, i8 u0xb3, i8 u0xb0, i8 u0x49, i8 u0x4c, i8 u0x81, i8 u0xa8, i8 u0x5d, i8 u0xe0, i8 u0xa9, i8 u0x7e, i8 u0xca, i8 u0x42 ], ; module_uuid: db4a7443-b0b3-4c49-81a8-5de0a97eca42
		i32 5, ; uint32_t entry_count
		i32 4, ; uint32_t duplicate_count
		ptr @module12_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module12_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.12_assembly_name, ; assembly_name: Xamarin.AndroidX.Loader
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 12
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x45, i8 u0x21, i8 u0x8b, i8 u0x33, i8 u0x33, i8 u0x69, i8 u0xc8, i8 u0x4a, i8 u0xa1, i8 u0x28, i8 u0x27, i8 u0x50, i8 u0x96, i8 u0xd4, i8 u0xd8, i8 u0x23 ], ; module_uuid: 338b2145-6933-4ac8-a128-275096d4d823
		i32 3, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module13_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module13_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.13_assembly_name, ; assembly_name: Xamarin.AndroidX.Lifecycle.LiveData.Core
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 13
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x49, i8 u0x1b, i8 u0xa5, i8 u0x70, i8 u0x1d, i8 u0x97, i8 u0xe4, i8 u0x4e, i8 u0xa2, i8 u0xf8, i8 u0x7d, i8 u0x4b, i8 u0x8a, i8 u0xeb, i8 u0x9c, i8 u0x05 ], ; module_uuid: 70a51b49-971d-4ee4-a2f8-7d4b8aeb9c05
		i32 6, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module14_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module14_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.14_assembly_name, ; assembly_name: Xamarin.AndroidX.Navigation.Runtime.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 14
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x4d, i8 u0xe7, i8 u0x52, i8 u0x43, i8 u0xcb, i8 u0xaf, i8 u0x34, i8 u0x49, i8 u0x8c, i8 u0xd1, i8 u0xff, i8 u0x5d, i8 u0x13, i8 u0x3b, i8 u0xbc, i8 u0x79 ], ; module_uuid: 4352e74d-afcb-4934-8cd1-ff5d133bbc79
		i32 1, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module15_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module15_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.15_assembly_name, ; assembly_name: Xamarin.AndroidX.CustomView
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 15
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x58, i8 u0x1c, i8 u0x05, i8 u0x15, i8 u0xe9, i8 u0x45, i8 u0xd9, i8 u0x4b, i8 u0xba, i8 u0xf1, i8 u0x9f, i8 u0x09, i8 u0x11, i8 u0x36, i8 u0x86, i8 u0x76 ], ; module_uuid: 15051c58-45e9-4bd9-baf1-9f0911368676
		i32 2, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module16_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.16_assembly_name, ; assembly_name: Nalu.Maui.TaskFlow
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 16
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x63, i8 u0x02, i8 u0xba, i8 u0x1f, i8 u0x86, i8 u0x94, i8 u0xe9, i8 u0x41, i8 u0x9b, i8 u0xb2, i8 u0x5a, i8 u0x65, i8 u0xed, i8 u0x7b, i8 u0x17, i8 u0xf3 ], ; module_uuid: 1fba0263-9486-41e9-9bb2-5a65ed7b17f3
		i32 71, ; uint32_t entry_count
		i32 22, ; uint32_t duplicate_count
		ptr @module17_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module17_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.17_assembly_name, ; assembly_name: Xamarin.AndroidX.Core
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 17
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x66, i8 u0x0c, i8 u0x40, i8 u0x0c, i8 u0xc4, i8 u0xbd, i8 u0x20, i8 u0x43, i8 u0xa0, i8 u0x1e, i8 u0x01, i8 u0xfc, i8 u0x8f, i8 u0x25, i8 u0x77, i8 u0xde ], ; module_uuid: 0c400c66-bdc4-4320-a01e-01fc8f2577de
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module18_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.18_assembly_name, ; assembly_name: SkiaSharp.Views.Maui.Core
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 18
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x67, i8 u0x5d, i8 u0xef, i8 u0xad, i8 u0x5b, i8 u0xd7, i8 u0xe4, i8 u0x41, i8 u0x96, i8 u0xe2, i8 u0x1b, i8 u0xe6, i8 u0x67, i8 u0xfb, i8 u0xfa, i8 u0x23 ], ; module_uuid: adef5d67-d75b-41e4-96e2-1be667fbfa23
		i32 55, ; uint32_t entry_count
		i32 19, ; uint32_t duplicate_count
		ptr @module19_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module19_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.19_assembly_name, ; assembly_name: Xamarin.AndroidX.AppCompat
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 19
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x6f, i8 u0x09, i8 u0x5f, i8 u0x96, i8 u0x5a, i8 u0x0a, i8 u0xbd, i8 u0x40, i8 u0xa6, i8 u0x44, i8 u0xc5, i8 u0x97, i8 u0xa7, i8 u0x18, i8 u0x41, i8 u0x4e ], ; module_uuid: 965f096f-0a5a-40bd-a644-c597a718414e
		i32 100, ; uint32_t entry_count
		i32 7, ; uint32_t duplicate_count
		ptr @module20_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module20_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.20_assembly_name, ; assembly_name: Microsoft.Maui
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 20
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x71, i8 u0x8e, i8 u0xfd, i8 u0x41, i8 u0xe8, i8 u0x30, i8 u0xb6, i8 u0x44, i8 u0x95, i8 u0x98, i8 u0xfd, i8 u0x90, i8 u0x65, i8 u0x11, i8 u0x58, i8 u0x92 ], ; module_uuid: 41fd8e71-30e8-44b6-9598-fd9065115892
		i32 7, ; uint32_t entry_count
		i32 4, ; uint32_t duplicate_count
		ptr @module21_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module21_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.21_assembly_name, ; assembly_name: Xamarin.AndroidX.ViewPager
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 21
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x80, i8 u0xcd, i8 u0x7f, i8 u0x0e, i8 u0x04, i8 u0xf5, i8 u0xfb, i8 u0x49, i8 u0x8c, i8 u0xaa, i8 u0xbc, i8 u0x95, i8 u0x5e, i8 u0x97, i8 u0xe3, i8 u0x6a ], ; module_uuid: 0e7fcd80-f504-49fb-8caa-bc955e97e36a
		i32 3, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module22_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module22_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.22_assembly_name, ; assembly_name: Xamarin.AndroidX.CoordinatorLayout
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 22
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x88, i8 u0xb1, i8 u0x70, i8 u0x79, i8 u0xc9, i8 u0xd9, i8 u0x31, i8 u0x42, i8 u0x9b, i8 u0xd1, i8 u0xfc, i8 u0x28, i8 u0x2c, i8 u0x03, i8 u0x88, i8 u0x0b ], ; module_uuid: 7970b188-d9c9-4231-9bd1-fc282c03880b
		i32 99, ; uint32_t entry_count
		i32 35, ; uint32_t duplicate_count
		ptr @module23_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module23_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.23_assembly_name, ; assembly_name: Xamarin.Google.Android.Material
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 23
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x90, i8 u0x5c, i8 u0x80, i8 u0x8b, i8 u0x1f, i8 u0xe1, i8 u0xcf, i8 u0x4f, i8 u0x81, i8 u0x54, i8 u0x45, i8 u0x7f, i8 u0xdb, i8 u0xca, i8 u0x8f, i8 u0x25 ], ; module_uuid: 8b805c90-e11f-4fcf-8154-457fdbca8f25
		i32 5, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module24_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.24_assembly_name, ; assembly_name: Nalu.Maui.Navigation
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 24
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x98, i8 u0xd2, i8 u0xea, i8 u0xec, i8 u0x15, i8 u0x2b, i8 u0xfb, i8 u0x4f, i8 u0x9c, i8 u0xc7, i8 u0xda, i8 u0x07, i8 u0x17, i8 u0xcb, i8 u0xbe, i8 u0x99 ], ; module_uuid: ecead298-2b15-4ffb-9cc7-da0717cbbe99
		i32 12, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module25_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.25_assembly_name, ; assembly_name: Nalu.Maui.VirtualScroll
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 25
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9a, i8 u0x5c, i8 u0x47, i8 u0x24, i8 u0x30, i8 u0x54, i8 u0x23, i8 u0x4a, i8 u0x91, i8 u0x3a, i8 u0x55, i8 u0x61, i8 u0xe5, i8 u0xd7, i8 u0xa6, i8 u0x65 ], ; module_uuid: 24475c9a-5430-4a23-913a-5561e5d7a665
		i32 6, ; uint32_t entry_count
		i32 3, ; uint32_t duplicate_count
		ptr @module26_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module26_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.26_assembly_name, ; assembly_name: Xamarin.AndroidX.Lifecycle.Common.Jvm
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 26
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9c, i8 u0x27, i8 u0x9b, i8 u0x1f, i8 u0x69, i8 u0x6d, i8 u0x8c, i8 u0x4e, i8 u0xb5, i8 u0x5c, i8 u0x9f, i8 u0x1c, i8 u0x43, i8 u0xf8, i8 u0xd6, i8 u0xf6 ], ; module_uuid: 1f9b279c-6d69-4e8c-b55c-9f1c43f8d6f6
		i32 7, ; uint32_t entry_count
		i32 7, ; uint32_t duplicate_count
		ptr @module27_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module27_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.27_assembly_name, ; assembly_name: Xamarin.KotlinX.Coroutines.Core.Jvm
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 27
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9c, i8 u0x5c, i8 u0x15, i8 u0xd8, i8 u0xe9, i8 u0x53, i8 u0x62, i8 u0x40, i8 u0x8e, i8 u0x17, i8 u0x52, i8 u0x3c, i8 u0x76, i8 u0x50, i8 u0x7c, i8 u0x77 ], ; module_uuid: d8155c9c-53e9-4062-8e17-523c76507c77
		i32 10, ; uint32_t entry_count
		i32 9, ; uint32_t duplicate_count
		ptr @module28_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module28_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.28_assembly_name, ; assembly_name: Xamarin.KotlinX.Serialization.Core.Jvm
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 28
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0x9f, i8 u0xa9, i8 u0xd6, i8 u0xba, i8 u0xc9, i8 u0xd4, i8 u0xf5, i8 u0x47, i8 u0xb0, i8 u0x58, i8 u0x6f, i8 u0x73, i8 u0x3e, i8 u0x85, i8 u0x7b, i8 u0x05 ], ; module_uuid: bad6a99f-d4c9-47f5-b058-6f733e857b05
		i32 14, ; uint32_t entry_count
		i32 2, ; uint32_t duplicate_count
		ptr @module29_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module29_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.29_assembly_name, ; assembly_name: Java.Interop
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 29
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xa2, i8 u0x84, i8 u0x88, i8 u0x87, i8 u0x4e, i8 u0x31, i8 u0xec, i8 u0x44, i8 u0xa8, i8 u0xac, i8 u0xed, i8 u0xb7, i8 u0xfa, i8 u0x2e, i8 u0x4f, i8 u0x6d ], ; module_uuid: 878884a2-314e-44ec-a8ac-edb7fa2e4f6d
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module30_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.30_assembly_name, ; assembly_name: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 30
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xa5, i8 u0x20, i8 u0xd8, i8 u0x22, i8 u0xaf, i8 u0xde, i8 u0x73, i8 u0x4b, i8 u0x82, i8 u0x37, i8 u0x04, i8 u0x33, i8 u0x74, i8 u0x0d, i8 u0x76, i8 u0x7e ], ; module_uuid: 22d820a5-deaf-4b73-8237-0433740d767e
		i32 41, ; uint32_t entry_count
		i32 21, ; uint32_t duplicate_count
		ptr @module31_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module31_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.31_assembly_name, ; assembly_name: Xamarin.AndroidX.RecyclerView
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 31
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xa6, i8 u0x08, i8 u0xce, i8 u0x37, i8 u0x9f, i8 u0xa4, i8 u0x4c, i8 u0x45, i8 u0x9b, i8 u0x8b, i8 u0x8f, i8 u0xcf, i8 u0x2c, i8 u0x01, i8 u0xc1, i8 u0x37 ], ; module_uuid: 37ce08a6-a49f-454c-9b8b-8fcf2c01c137
		i32 20, ; uint32_t entry_count
		i32 10, ; uint32_t duplicate_count
		ptr @module32_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module32_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.32_assembly_name, ; assembly_name: Xamarin.AndroidX.Fragment
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 32
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xb6, i8 u0xef, i8 u0x02, i8 u0xfe, i8 u0xa5, i8 u0x9a, i8 u0xc3, i8 u0x45, i8 u0xb1, i8 u0x5b, i8 u0xb5, i8 u0xf3, i8 u0xf6, i8 u0x0e, i8 u0x08, i8 u0x6c ], ; module_uuid: fe02efb6-9aa5-45c3-b15b-b5f3f60e086c
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module33_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.33_assembly_name, ; assembly_name: Xamarin.AndroidX.Collection.Jvm
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 33
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xc5, i8 u0x3a, i8 u0x03, i8 u0x33, i8 u0x89, i8 u0x4c, i8 u0x40, i8 u0x4f, i8 u0xa2, i8 u0xab, i8 u0x2a, i8 u0xa2, i8 u0xa8, i8 u0x02, i8 u0x5a, i8 u0xac ], ; module_uuid: 33033ac5-4c89-4f40-a2ab-2aa2a8025aac
		i32 1, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module34_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.34_assembly_name, ; assembly_name: Nalu.Maui.Layouts
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 34
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xc9, i8 u0x2b, i8 u0x51, i8 u0xcc, i8 u0xb4, i8 u0xa2, i8 u0x53, i8 u0x49, i8 u0x88, i8 u0xc3, i8 u0x76, i8 u0xf7, i8 u0xc3, i8 u0x39, i8 u0x39, i8 u0xd5 ], ; module_uuid: cc512bc9-a2b4-4953-88c3-76f7c33939d5
		i32 109, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module35_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.35_assembly_name, ; assembly_name: Microsoft.Maui.Controls
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 35
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xca, i8 u0x03, i8 u0xe6, i8 u0xb1, i8 u0xa0, i8 u0x40, i8 u0x80, i8 u0x4f, i8 u0x9f, i8 u0xcd, i8 u0xa2, i8 u0xcf, i8 u0xcd, i8 u0x63, i8 u0xe1, i8 u0x8d ], ; module_uuid: b1e603ca-40a0-4f80-9fcd-a2cfcd63e18d
		i32 2, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module36_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module36_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.36_assembly_name, ; assembly_name: Xamarin.AndroidX.SavedState.SavedState.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 36
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xce, i8 u0x54, i8 u0xa5, i8 u0xd1, i8 u0xd5, i8 u0x7b, i8 u0x9d, i8 u0x47, i8 u0xb4, i8 u0x0b, i8 u0x7f, i8 u0x8d, i8 u0x8b, i8 u0xe4, i8 u0x4a, i8 u0x8c ], ; module_uuid: d1a554ce-7bd5-479d-b40b-7f8d8be44a8c
		i32 2, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module37_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.37_assembly_name, ; assembly_name: Xamarin.AndroidX.AppCompat.AppCompatResources
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 37
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xdd, i8 u0x02, i8 u0xe3, i8 u0xe6, i8 u0x21, i8 u0xff, i8 u0x4d, i8 u0x44, i8 u0x97, i8 u0xfd, i8 u0x3a, i8 u0x22, i8 u0x81, i8 u0x55, i8 u0x0f, i8 u0xf1 ], ; module_uuid: e6e302dd-ff21-444d-97fd-3a2281550ff1
		i32 24, ; uint32_t entry_count
		i32 19, ; uint32_t duplicate_count
		ptr @module38_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module38_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.38_assembly_name, ; assembly_name: Xamarin.Kotlin.StdLib
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 38
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xe1, i8 u0x31, i8 u0x18, i8 u0x91, i8 u0xe1, i8 u0x34, i8 u0x00, i8 u0x41, i8 u0x80, i8 u0xb3, i8 u0xcc, i8 u0xbd, i8 u0x33, i8 u0x0c, i8 u0xf7, i8 u0xa9 ], ; module_uuid: 911831e1-34e1-4100-80b3-ccbd330cf7a9
		i32 7, ; uint32_t entry_count
		i32 5, ; uint32_t duplicate_count
		ptr @module39_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module39_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.39_assembly_name, ; assembly_name: Xamarin.AndroidX.ViewPager2
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 39
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xe6, i8 u0xd0, i8 u0xc4, i8 u0x2f, i8 u0x05, i8 u0x37, i8 u0x90, i8 u0x44, i8 u0xa7, i8 u0xc3, i8 u0x58, i8 u0xf9, i8 u0x7c, i8 u0x10, i8 u0x34, i8 u0xa8 ], ; module_uuid: 2fc4d0e6-3705-4490-a7c3-58f97c1034a8
		i32 7, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module40_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module40_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.40_assembly_name, ; assembly_name: Xamarin.AndroidX.Browser
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 40
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xe9, i8 u0xba, i8 u0x2d, i8 u0xca, i8 u0xbd, i8 u0x4d, i8 u0x04, i8 u0x4c, i8 u0xa3, i8 u0x6d, i8 u0x2b, i8 u0x89, i8 u0xfe, i8 u0xed, i8 u0x44, i8 u0x61 ], ; module_uuid: ca2dbae9-4dbd-4c04-a36d-2b89feed4461
		i32 4, ; uint32_t entry_count
		i32 1, ; uint32_t duplicate_count
		ptr @module41_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module41_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.41_assembly_name, ; assembly_name: Xamarin.AndroidX.DrawerLayout
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 41
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xee, i8 u0xd3, i8 u0x74, i8 u0xec, i8 u0x40, i8 u0x3d, i8 u0x87, i8 u0x44, i8 u0x9a, i8 u0x24, i8 u0x27, i8 u0x98, i8 u0xe2, i8 u0x33, i8 u0xdf, i8 u0x4e ], ; module_uuid: ec74d3ee-3d40-4487-9a24-2798e233df4e
		i32 10, ; uint32_t entry_count
		i32 0, ; uint32_t duplicate_count
		ptr @module42_managed_to_java, ; TypeMapModuleEntry* map
		ptr null, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.42_assembly_name, ; assembly_name: SkiaSharp.Views.Android
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	}, ; 42
	%struct.TypeMapModule {
		[16 x i8] [ i8 u0xf3, i8 u0xb8, i8 u0x92, i8 u0x24, i8 u0x30, i8 u0xc3, i8 u0xb6, i8 u0x4e, i8 u0x90, i8 u0x7f, i8 u0x5c, i8 u0xeb, i8 u0x79, i8 u0x95, i8 u0x65, i8 u0xe5 ], ; module_uuid: 2492b8f3-c330-4eb6-907f-5ceb799565e5
		i32 55, ; uint32_t entry_count
		i32 11, ; uint32_t duplicate_count
		ptr @module43_managed_to_java, ; TypeMapModuleEntry* map
		ptr @module43_managed_to_java_duplicates, ; TypeMapModuleEntry* duplicate_map
		ptr @.TypeMapModule.43_assembly_name, ; assembly_name: Xamarin.AndroidX.ConstraintLayout.Core
		ptr null, ; MonoImage* image
		i32 0, ; uint32_t java_name_width
		ptr null; uint8_t* java_map
	} ; 43
], align 16

; Java types name hashes
@map_java_hashes = dso_local local_unnamed_addr constant [1333 x i64] [
	i64 u0x00063287e4c20d8e, ; 0 => android/widget/AbsListView$OnScrollListener
	i64 u0x00372cd76802b508, ; 1 => com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener
	i64 u0x0054e7b33c6d2262, ; 2 => com/google/android/material/bottomnavigation/BottomNavigationView
	i64 u0x00acd1e6ad3a3aeb, ; 3 => androidx/core/view/autofill/AutofillIdCompat
	i64 u0x00dc93999daef2c7, ; 4 => android/opengl/GLES20
	i64 u0x011e707a7e884224, ; 5 => mono/com/google/android/material/textfield/TextInputLayout_OnEndIconChangedListenerImplementor
	i64 u0x013d70f30586d278, ; 6 => javax/net/ssl/KeyManagerFactory
	i64 u0x017c0bbcb46cf6dd, ; 7 => android/widget/AutoCompleteTextView
	i64 u0x01a16e6c243bd5d5, ; 8 => mono/com/google/android/material/navigation/NavigationBarView_OnItemSelectedListenerImplementor
	i64 u0x01afc15612f0c88a, ; 9 => com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy
	i64 u0x01beb04ccd88502c, ; 10 => java/util/ListIterator
	i64 u0x01cd624f1e38cc9f, ; 11 => java/lang/Byte
	i64 u0x0209e6b0e020f217, ; 12 => com/google/android/material/slider/LabelFormatter
	i64 u0x020b1cbd9e125d93, ; 13 => crc645d80431ce5f73f11/SimpleViewHolder
	i64 u0x0229061b4cf9587d, ; 14 => crc6452ffdc5b34af3a0f/MauiMaterialPicker
	i64 u0x0286e891cbd384d2, ; 15 => crc640ec207abc449b2ca/ShellSearchView
	i64 u0x0304e457b1d15194, ; 16 => android/view/ViewGroup$MarginLayoutParams
	i64 u0x0318f6ff5c94fca0, ; 17 => androidx/navigation/NavDeepLinkBuilder
	i64 u0x0322801148f8b287, ; 18 => androidx/activity/result/contract/ActivityResultContract$SynchronousResult
	i64 u0x03cc98b851d4262c, ; 19 => javax/net/ssl/SSLContext
	i64 u0x04048be4ab87bfe3, ; 20 => com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior
	i64 u0x041aa4da751eea19, ; 21 => android/text/style/CharacterStyle
	i64 u0x052f7633c840a026, ; 22 => mono/androidx/appcompat/widget/SearchView_OnCloseListenerImplementor
	i64 u0x05350b934830cb10, ; 23 => androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomVar
	i64 u0x0577cfd0edc0d47c, ; 24 => android/view/View$OnFocusChangeListener
	i64 u0x0596489d912d3819, ; 25 => android/text/method/TransformationMethod
	i64 u0x05d7cf579549a87a, ; 26 => crc6452ffdc5b34af3a0f/MauiWindowInsetListener
	i64 u0x05dce036569f9c03, ; 27 => androidx/lifecycle/LiveData
	i64 u0x067b9514e9165133, ; 28 => crc64fcf28c0e24b4cc31/ButtonHandler_ButtonClickListener
	i64 u0x06ad57e8bf09d1e3, ; 29 => crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputLayout
	i64 u0x06c347d38116f240, ; 30 => android/content/res/TypedArray
	i64 u0x06d489c43d721a65, ; 31 => androidx/activity/result/contract/ActivityResultContracts
	i64 u0x06f84afe4273c430, ; 32 => java/net/InetSocketAddress
	i64 u0x0739ad5d57f8f5c2, ; 33 => androidx/appcompat/widget/AppCompatImageView
	i64 u0x07ccfc99029994fb, ; 34 => androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo
	i64 u0x07e5f287ce6cc74a, ; 35 => crc6452ffdc5b34af3a0f/MauiMaterialTextInputLayout
	i64 u0x07ede16120373a51, ; 36 => androidx/appcompat/view/menu/SubMenuBuilder
	i64 u0x083e83bb2321dd50, ; 37 => java/util/Random
	i64 u0x084a34f091eff169, ; 38 => org/xml/sax/ErrorHandler
	i64 u0x084bde0945f24428, ; 39 => androidx/navigation/fragment/FragmentNavigator$Destination
	i64 u0x087fb80a227e5598, ; 40 => android/view/OrientationEventListener
	i64 u0x08ba5597603eed52, ; 41 => androidx/core/view/WindowInsetsAnimationControlListenerCompat
	i64 u0x0905261267c34df0, ; 42 => mono/android/content/DialogInterface_OnShowListenerImplementor
	i64 u0x094bbc5afd8d66c7, ; 43 => com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback
	i64 u0x09b247fe94b37abd, ; 44 => mono/android/view/animation/Animation_AnimationListenerImplementor
	i64 u0x09d48734e4cccbbb, ; 45 => androidx/constraintlayout/widget/SharedValues
	i64 u0x09df54a3005226e6, ; 46 => crc640ec207abc449b2ca/ContainerView
	i64 u0x09f386b034c10e2a, ; 47 => java/util/function/IntFunction
	i64 u0x0a0991adfec5ebd3, ; 48 => mono/android/animation/ValueAnimator_AnimatorUpdateListenerImplementor
	i64 u0x0a364502506e12a9, ; 49 => android/os/CancellationSignal
	i64 u0x0a8602f2e894a9bc, ; 50 => crc64e1fb321c08285b90/ListViewAdapter
	i64 u0x0a8a26238002df46, ; 51 => crc6452ffdc5b34af3a0f/MauiScrollView
	i64 u0x0ab77b7a4f03d9cf, ; 52 => android/widget/Adapter
	i64 u0x0af196d66b6eb98e, ; 53 => java/text/SimpleDateFormat
	i64 u0x0af6bbc9a990389a, ; 54 => androidx/recyclerview/widget/RecyclerView$ViewCacheExtension
	i64 u0x0b0564f1b7e44272, ; 55 => crc6452ffdc5b34af3a0f/StackNavigationManager_Callbacks
	i64 u0x0b1da699fb29019a, ; 56 => android/os/BaseBundle
	i64 u0x0b2f6bb81a5e8a0e, ; 57 => androidx/constraintlayout/core/widgets/analyzer/WidgetGroup
	i64 u0x0b37b9280897d790, ; 58 => androidx/constraintlayout/core/widgets/analyzer/ChainRun
	i64 u0x0b6d47b337d450b1, ; 59 => androidx/lifecycle/viewmodel/ViewModelInitializer
	i64 u0x0b7577088357f3f9, ; 60 => androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab
	i64 u0x0b821ae2cca6f82f, ; 61 => android/content/DialogInterface$OnCancelListener
	i64 u0x0b95dc6056abf25b, ; 62 => android/widget/FrameLayout
	i64 u0x0bcf593ba778d90f, ; 63 => kotlinx/coroutines/flow/MutableStateFlow
	i64 u0x0bfe5bf6e2ec66db, ; 64 => androidx/constraintlayout/core/motion/MotionPaths
	i64 u0x0c06c8a9566dbbf4, ; 65 => crc646c15a5cc8491a09d/ClippableContentViewGroup
	i64 u0x0c0a7525da1b8186, ; 66 => android/view/TextureView$SurfaceTextureListener
	i64 u0x0c1be6a7725448ca, ; 67 => com/google/android/material/datepicker/CalendarConstraints$DateValidator
	i64 u0x0c44130caa233945, ; 68 => mono/android/runtime/JavaObject
	i64 u0x0c6bd98168627900, ; 69 => android/text/InputFilter
	i64 u0x0c85b86a8e0eff58, ; 70 => com/google/android/material/appbar/HeaderBehavior
	i64 u0x0d9335f0988cd796, ; 71 => java/util/HashMap
	i64 u0x0d9e37c6bdb77f79, ; 72 => crc645d80431ce5f73f11/SimpleItemTouchHelperCallback
	i64 u0x0e38d8eb3df32a4b, ; 73 => com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener
	i64 u0x0e69182a0612bdd6, ; 74 => android/content/DialogInterface$OnDismissListener
	i64 u0x0ebebecd09cd0cae, ; 75 => android/text/Html$TagHandler
	i64 u0x0ec3cd3f9f5973bd, ; 76 => android/graphics/drawable/GradientDrawable$Orientation
	i64 u0x0ed9459c549526c1, ; 77 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat
	i64 u0x0ed9b515d1a1ba47, ; 78 => crc64d03425a244440d8e/AnimatorIsRunningListener
	i64 u0x0eda567aa6841ee4, ; 79 => android/graphics/Region$Op
	i64 u0x0ee5ee864926cdee, ; 80 => android/graphics/Path$FillType
	i64 u0x0f17a8f7ec719595, ; 81 => com/google/android/material/tabs/TabLayout$TabView
	i64 u0x0f19880eab4d46e0, ; 82 => androidx/constraintlayout/widget/ConstraintSet$PropertySet
	i64 u0x0f3fd32f189104c9, ; 83 => com/google/android/material/appbar/ViewOffsetBehavior
	i64 u0x0f76e24fc1b42556, ; 84 => android/text/SpannableStringInternal
	i64 u0x0fbb00760377c24f, ; 85 => kotlinx/coroutines/flow/FlowCollector
	i64 u0x0fbc66cd2b1b4e77, ; 86 => androidx/recyclerview/widget/ItemTouchHelper
	i64 u0x0fbd1a2d794a9718, ; 87 => android/widget/ListAdapter
	i64 u0x0fc3f48bd51825ba, ; 88 => androidx/recyclerview/widget/LinearSnapHelper
	i64 u0x0fde55aa845991e2, ; 89 => android/graphics/drawable/Drawable$ConstantState
	i64 u0x0fdf6e61cfd83719, ; 90 => crc64fcf28c0e24b4cc31/ButtonHandler_ButtonTouchListener
	i64 u0x0ffc76be20a2cd20, ; 91 => com/google/android/material/textview/MaterialTextView
	i64 u0x1014bd1f67aeb8ec, ; 92 => crc64e1fb321c08285b90/ListViewRenderer_SwipeRefreshLayoutWithFixedNestedScrolling
	i64 u0x102731205d6f1f1c, ; 93 => android/graphics/Path
	i64 u0x103d8579c39974d7, ; 94 => androidx/core/view/DisplayCutoutCompat
	i64 u0x1050b555cc009f77, ; 95 => crc6452ffdc5b34af3a0f/MauiSwipeView
	i64 u0x106be7c89662702e, ; 96 => java/net/Proxy$Type
	i64 u0x107b4c2c21d9edc5, ; 97 => android/os/PersistableBundle
	i64 u0x109c056c6dd543bd, ; 98 => crc6452ffdc5b34af3a0f/MauiMaterialButton_MauiResizableDrawable
	i64 u0x10c679e259e44696, ; 99 => androidx/constraintlayout/core/widgets/analyzer/VerticalWidgetRun
	i64 u0x10c9b82608fa3cb1, ; 100 => crc64b5e713d400f589b7/MauiDrawable
	i64 u0x10cc64dc53558d33, ; 101 => android/content/ComponentName
	i64 u0x10e015905ca8bd0f, ; 102 => java/security/cert/Certificate
	i64 u0x10e1dea8929df694, ; 103 => android/graphics/drawable/DrawableContainer
	i64 u0x110217f9f8accd72, ; 104 => android/view/WindowInsetsController
	i64 u0x1129f447a445239d, ; 105 => crc64fcf28c0e24b4cc31/HybridWebViewHandler_HybridWebViewJavaScriptInterface
	i64 u0x11487815b4917a9b, ; 106 => javax/microedition/khronos/egl/EGLConfig
	i64 u0x1164c65024672407, ; 107 => crc6405d3442bc172c5a3/NaluShellItemRendererOuterLayout
	i64 u0x116532ec07ee0771, ; 108 => java/security/spec/KeySpec
	i64 u0x116c2eefcbe49da3, ; 109 => crc645d80431ce5f73f11/SelectableItemsViewAdapter_2
	i64 u0x1180f07c8e6b509c, ; 110 => android/graphics/drawable/GradientDrawable
	i64 u0x11b3df35e5eac800, ; 111 => androidx/appcompat/app/ActionBar$OnNavigationListener
	i64 u0x11cef49ec24439a7, ; 112 => androidx/core/graphics/Insets
	i64 u0x11d17bb5232d3c3a, ; 113 => android/view/ContentInfo
	i64 u0x11ea3ec2f9841e81, ; 114 => android/view/View$OnLayoutChangeListener
	i64 u0x126fd2f9b666ff17, ; 115 => android/text/style/MetricAffectingSpan
	i64 u0x1280a30643599898, ; 116 => androidx/recyclerview/widget/SnapHelper
	i64 u0x12c273589e7bbe16, ; 117 => android/view/DragEvent
	i64 u0x12d291163c1f15a6, ; 118 => crc64e1fb321c08285b90/EntryCellView
	i64 u0x12d98d2a69fbf9c9, ; 119 => crc648e35430423bd4943/SKGLSurfaceViewRenderer
	i64 u0x12f689238a395eea, ; 120 => androidx/appcompat/widget/SearchView$OnSuggestionListener
	i64 u0x130d1a4620d1fed3, ; 121 => androidx/constraintlayout/core/motion/utils/CurveFit
	i64 u0x13325e9f8e28a522, ; 122 => mono/androidx/viewpager/widget/ViewPager_OnPageChangeListenerImplementor
	i64 u0x134fb5354fb590b7, ; 123 => kotlin/reflect/KCallable
	i64 u0x1377bd48a9f09d19, ; 124 => androidx/recyclerview/widget/RecyclerView$OnScrollListener
	i64 u0x13e5902d3b855db6, ; 125 => javax/net/ssl/TrustManagerFactory
	i64 u0x13e7a20cea38d010, ; 126 => kotlin/reflect/KFunction
	i64 u0x146350135c295cb0, ; 127 => android/animation/Animator$AnimatorListener
	i64 u0x14967cd55ee6609b, ; 128 => android/graphics/BitmapShader
	i64 u0x14f54e7c28873e52, ; 129 => android/opengl/GLSurfaceView
	i64 u0x150e9f9d467462d4, ; 130 => java/io/RandomAccessFile
	i64 u0x15682bdd2dfb6d3f, ; 131 => android/widget/RemoteViews
	i64 u0x15771589264f32c6, ; 132 => java/util/List
	i64 u0x1644b711fd942b58, ; 133 => crc645d80431ce5f73f11/EdgeSnapHelper
	i64 u0x16698ccdb078d100, ; 134 => androidx/core/app/ActivityOptionsCompat
	i64 u0x167be582da7ac6ee, ; 135 => android/view/WindowInsetsController$OnControllableInsetsChangedListener
	i64 u0x16b07129ee36476e, ; 136 => android/os/PowerManager
	i64 u0x16c70a05a8455695, ; 137 => android/view/inputmethod/InputMethodManager
	i64 u0x16e14ff007911a7e, ; 138 => crc648e35430423bd4943/SKCanvasView
	i64 u0x1709693bced8b619, ; 139 => android/view/animation/Animation
	i64 u0x1759b71b41bc5f1b, ; 140 => android/content/pm/PackageItemInfo
	i64 u0x1786d279d508dd51, ; 141 => java/nio/FloatBuffer
	i64 u0x17948f96f25227f0, ; 142 => crc64f728827fec74e9c3/Toolbar_Container
	i64 u0x17baebf9734ef906, ; 143 => kotlinx/serialization/KSerializer
	i64 u0x17d515a2d5a2d88d, ; 144 => crc64ba438d8f48cf7e75/ActivityResultCallback_1
	i64 u0x17e1aa318b621d80, ; 145 => androidx/lifecycle/LifecycleOwner
	i64 u0x1830778aad99d496, ; 146 => androidx/lifecycle/ViewModelProvider
	i64 u0x1895f55b7520a32a, ; 147 => android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo
	i64 u0x18c2a1de38f367ba, ; 148 => crc64e1fb321c08285b90/TableViewModelRenderer
	i64 u0x190f07cff0012f30, ; 149 => crc64e1fb321c08285b90/ListViewRenderer_ListViewSwipeRefreshLayoutListener
	i64 u0x193ea5b13d78ca47, ; 150 => androidx/appcompat/view/menu/MenuPresenter
	i64 u0x194b32fbae047fc7, ; 151 => net/dot/jni/internal/JavaProxyObject
	i64 u0x1950fac852291891, ; 152 => android/view/WindowInsetsAnimationControlListener
	i64 u0x19865a64d4def632, ; 153 => com/google/android/material/textfield/TextInputLayout$LengthCounter
	i64 u0x1a65dab33401d766, ; 154 => androidx/navigation/NavController$OnDestinationChangedListener
	i64 u0x1aa0a60958ec3c4d, ; 155 => androidx/constraintlayout/core/motion/MotionWidget
	i64 u0x1aaa6a9aa98275b2, ; 156 => com/google/android/material/appbar/AppBarLayout$ChildScrollEffect
	i64 u0x1b29c7f2e6924840, ; 157 => java/text/DateFormat
	i64 u0x1b89ef46042e2c03, ; 158 => android/text/method/MetaKeyKeyListener
	i64 u0x1c123737ef8a7675, ; 159 => android/app/ActivityManager
	i64 u0x1c12fdf7f5eb99bc, ; 160 => androidx/constraintlayout/core/state/CorePixelDp
	i64 u0x1cbdcf00c44f2034, ; 161 => androidx/lifecycle/Observer
	i64 u0x1d72329005762b4a, ; 162 => java/util/AbstractSet
	i64 u0x1da654e027889141, ; 163 => crc640ec207abc449b2ca/ShellFlyoutRenderer
	i64 u0x1dc163de5519f3ef, ; 164 => com/google/android/material/shape/CornerSize
	i64 u0x1df6cb381b21c3e5, ; 165 => crc6452ffdc5b34af3a0f/LayoutViewGroup
	i64 u0x1e0000284caa3573, ; 166 => android/os/LocaleList
	i64 u0x1e04bf19f9c14045, ; 167 => android/util/AttributeSet
	i64 u0x1e25af870a8898ca, ; 168 => android/animation/ValueAnimator$DurationScaleChangeListener
	i64 u0x1e549855226528a2, ; 169 => java/io/InterruptedIOException
	i64 u0x1e69018626ef9ffb, ; 170 => android/os/Handler
	i64 u0x1e72ebd893590a84, ; 171 => mono/androidx/core/view/WindowInsetsControllerCompat_OnControllableInsetsChangedListenerImplementor
	i64 u0x1e957b3efd87ae08, ; 172 => android/content/res/ColorStateList
	i64 u0x1eef7492beaf81e2, ; 173 => android/os/IInterface
	i64 u0x1f1c67510e09629c, ; 174 => androidx/constraintlayout/core/widgets/analyzer/DependencyGraph
	i64 u0x1f76a92524b92e96, ; 175 => android/graphics/Region
	i64 u0x1fb6522f1211b131, ; 176 => androidx/core/view/WindowInsetsCompat
	i64 u0x201d0d80efb56cb8, ; 177 => android/opengl/GLSurfaceView$Renderer
	i64 u0x2060e7b63e4ce25d, ; 178 => com/google/android/material/dialog/MaterialAlertDialogBuilder
	i64 u0x20835bdace279d70, ; 179 => androidx/constraintlayout/motion/widget/MotionController
	i64 u0x208c2e59c4c6d758, ; 180 => java/util/function/ToIntFunction
	i64 u0x211719e0e41e966a, ; 181 => android/graphics/drawable/StateListDrawable
	i64 u0x218f07bbf08c531e, ; 182 => kotlin/coroutines/CoroutineContext$Key
	i64 u0x21b381333982058e, ; 183 => javax/net/SocketFactory
	i64 u0x21f14fa041848f8f, ; 184 => com/google/android/material/datepicker/MaterialDatePicker
	i64 u0x22436d73eb9797a7, ; 185 => android/content/IntentFilter
	i64 u0x225c20a45cb91cd7, ; 186 => java/lang/Error
	i64 u0x228edb5145b4bbc1, ; 187 => android/view/InputEvent
	i64 u0x22f341dcea6f3d85, ; 188 => androidx/core/content/pm/PackageInfoCompat
	i64 u0x23142080c6b7a295, ; 189 => android/graphics/drawable/BitmapDrawable
	i64 u0x23243faa046cf4fb, ; 190 => crc645d80431ce5f73f11/ItemsViewAdapter_2
	i64 u0x234193b9a430beb1, ; 191 => crc645d80431ce5f73f11/MauiCarouselRecyclerView
	i64 u0x23723f3ad12e14ff, ; 192 => com/google/android/material/timepicker/MaterialTimePicker$Builder
	i64 u0x2413290612c4bce3, ; 193 => mono/androidx/recyclerview/widget/RecyclerView_OnChildAttachStateChangeListenerImplementor
	i64 u0x24336b0b8aaf4cfe, ; 194 => androidx/appcompat/app/ActionBarDrawerToggle$Delegate
	i64 u0x24519c116d0ca8a6, ; 195 => crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_LongPressGestureListener
	i64 u0x24d34cdbf04208f8, ; 196 => android/window/InputTransferToken
	i64 u0x24f44152583c2169, ; 197 => androidx/core/view/WindowInsetsCompat$Type
	i64 u0x24f448339156297b, ; 198 => crc645d80431ce5f73f11/EndSingleSnapHelper
	i64 u0x24f7c38731b35c70, ; 199 => com/google/android/material/tabs/TabLayoutMediator
	i64 u0x250f0166bb46cb93, ; 200 => android/webkit/WebChromeClient
	i64 u0x25530a8d502e8309, ; 201 => crc6452ffdc5b34af3a0f/StepperHandlerManager_StepperListener
	i64 u0x2564914306a7d978, ; 202 => crc6452ffdc5b34af3a0f/MauiAccessibilityDelegateCompat
	i64 u0x258a3fdaab536970, ; 203 => crc64e1fb321c08285b90/BaseCellView
	i64 u0x25a3c7ca6cb66cfb, ; 204 => crc64fcf28c0e24b4cc31/EntryHandler2_ClearButtonClickListener
	i64 u0x25be0d44e61e2384, ; 205 => crc6452ffdc5b34af3a0f/AccessibilityDelegateCompatWrapper
	i64 u0x25c6e6948f7aabe5, ; 206 => crc64338477404e88479c/ColorChangeRevealDrawable
	i64 u0x26d52b7ae9ae9bc7, ; 207 => android/webkit/WebMessage
	i64 u0x272ea4375d87e30b, ; 208 => androidx/activity/result/ActivityResultCallback
	i64 u0x27f9c77948854f20, ; 209 => androidx/constraintlayout/core/widgets/WidgetContainer
	i64 u0x287bcca10e29c798, ; 210 => android/webkit/CookieManager
	i64 u0x28cad0b9244cc1b5, ; 211 => android/widget/ListView
	i64 u0x294713a0194d0119, ; 212 => mono/android/animation/AnimatorEventDispatcher
	i64 u0x296b87a36177ce1f, ; 213 => androidx/navigation/NavDeepLink
	i64 u0x2975831afa63f308, ; 214 => android/view/SearchEvent
	i64 u0x297a06a76a1a32e8, ; 215 => crc6452ffdc5b34af3a0f/MauiHybridWebView
	i64 u0x29c713799a61dfd3, ; 216 => android/graphics/PathEffect
	i64 u0x29d10d5373d0de51, ; 217 => android/app/TimePickerDialog
	i64 u0x29d741b98267cff9, ; 218 => crc645d80431ce5f73f11/EmptyViewAdapter
	i64 u0x29eea0438b34229e, ; 219 => android/widget/SearchView
	i64 u0x2a15272bf231e341, ; 220 => android/widget/EditText
	i64 u0x2aee053a4160bbec, ; 221 => kotlinx/coroutines/flow/Flow
	i64 u0x2b0628ca4f37d8bf, ; 222 => androidx/constraintlayout/core/motion/utils/KeyCache
	i64 u0x2b0fe993445bf1b9, ; 223 => crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputEditText
	i64 u0x2bcca4a8219ac237, ; 224 => javax/security/cert/X509Certificate
	i64 u0x2bd1ad3b5c2d27f0, ; 225 => android/graphics/BlendMode
	i64 u0x2bf6d6708afd9c04, ; 226 => androidx/savedstate/SavedStateRegistry
	i64 u0x2bf6dde72be3597b, ; 227 => crc640ec207abc449b2ca/ShellFlyoutLayout
	i64 u0x2bfb1e07ada83eca, ; 228 => androidx/lifecycle/viewmodel/CreationExtras$Key
	i64 u0x2c0c9dbeeb804874, ; 229 => android/widget/AdapterView
	i64 u0x2c30d6ecce5695fb, ; 230 => java/text/Format
	i64 u0x2c3a98b68817eb58, ; 231 => crc64e1fb321c08285b90/EntryCellEditText
	i64 u0x2c546f8dca46e363, ; 232 => androidx/navigation/NavType
	i64 u0x2ce3c962a914d7c5, ; 233 => crc64f728827fec74e9c3/TapWindowTracker_GestureListener
	i64 u0x2cf8d24c3d21e911, ; 234 => android/text/TextPaint
	i64 u0x2d266277f4578de8, ; 235 => kotlinx/serialization/encoding/Encoder
	i64 u0x2d394d9ef707bb4c, ; 236 => android/widget/AbsSeekBar
	i64 u0x2d6a6698637888af, ; 237 => com/google/android/material/tabs/TabLayout
	i64 u0x2dad289fa6207670, ; 238 => android/text/style/BackgroundColorSpan
	i64 u0x2dec2bee967cc82b, ; 239 => android/media/ExifInterface
	i64 u0x2e32d917423e8a15, ; 240 => androidx/constraintlayout/core/widgets/ConstraintAnchor$Type
	i64 u0x2e7ac01fdc3e9e8d, ; 241 => android/text/style/WrapTogetherSpan
	i64 u0x2eacb325830db74c, ; 242 => android/database/ContentObserver
	i64 u0x2ee44e544e7f31fb, ; 243 => crc645d80431ce5f73f11/SpacingItemDecoration
	i64 u0x2f0981f78fb0e06e, ; 244 => androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType
	i64 u0x2fdce3665d108d25, ; 245 => org/xml/sax/Attributes
	i64 u0x2ff9fb2c70f4f954, ; 246 => java/lang/SecurityException
	i64 u0x301a44a43e303285, ; 247 => crc645d80431ce5f73f11/SingleSnapHelper
	i64 u0x304444061162dbb8, ; 248 => androidx/appcompat/widget/AppCompatTextView
	i64 u0x3068b2cc16f39dc1, ; 249 => android/view/ContextMenu$ContextMenuInfo
	i64 u0x30abf4d5cd5193ea, ; 250 => kotlin/reflect/KAnnotatedElement
	i64 u0x315ed2c3714b7af8, ; 251 => kotlinx/serialization/encoding/CompositeDecoder
	i64 u0x316137951e53b82f, ; 252 => android/graphics/BlurMaskFilter
	i64 u0x31f3e97320dbde3b, ; 253 => crc64d03425a244440d8e/VirtualScrollTouchHelperCallback
	i64 u0x31f5b245195672b7, ; 254 => android/text/TextDirectionHeuristics
	i64 u0x31f6cbff3196a79a, ; 255 => android/content/IntentSender
	i64 u0x321c29cf8c6f7a93, ; 256 => android/content/res/Resources
	i64 u0x322a6d58316feaad, ; 257 => com/google/android/material/shape/ShapePathModel
	i64 u0x32d6a1d6ee9f6d5a, ; 258 => android/content/Intent
	i64 u0x32f4c79d0d754da7, ; 259 => android/content/ClipDescription
	i64 u0x332031975eda7654, ; 260 => java/lang/Boolean
	i64 u0x333aab094589d187, ; 261 => javax/microedition/khronos/egl/EGL10
	i64 u0x333c1e7a72efe803, ; 262 => com/google/android/material/shape/ShapePath
	i64 u0x33446dc637a16331, ; 263 => android/view/Menu
	i64 u0x335fb6d2f623be86, ; 264 => crc6452ffdc5b34af3a0f/MauiMaterialPickerBase
	i64 u0x33886795bd036f10, ; 265 => android/text/method/MovementMethod
	i64 u0x339314fb190f366a, ; 266 => androidx/appcompat/widget/Toolbar$OnMenuItemClickListener
	i64 u0x33d52fa94ce94e04, ; 267 => androidx/core/internal/view/SupportMenuItem
	i64 u0x33ff30e6692ebacc, ; 268 => androidx/core/widget/NestedScrollView$OnScrollChangeListener
	i64 u0x341bbef5c90eb7f5, ; 269 => crc6405d3442bc172c5a3/NaluShellItemRendererNavigationBlurSupportLayout
	i64 u0x3436cf09b45d055e, ; 270 => java/security/Principal
	i64 u0x348d00618320f783, ; 271 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat$TouchDelegateInfoCompat
	i64 u0x34922aa49b075749, ; 272 => androidx/activity/result/ActivityResultLauncher
	i64 u0x3493d4f185c2b950, ; 273 => android/view/animation/LinearInterpolator
	i64 u0x34a4414d9498be08, ; 274 => androidx/core/view/WindowInsetsControllerCompat
	i64 u0x34d3edeaafb781d0, ; 275 => android/text/InputFilter$LengthFilter
	i64 u0x34ea724457306e7f, ; 276 => crc6405d3442bc172c5a3/NaluShellItemRendererTabBarLayout
	i64 u0x3546d62b6750666a, ; 277 => crc645d80431ce5f73f11/TextViewHolder
	i64 u0x354fcde9fba66be0, ; 278 => android/content/DialogInterface$OnClickListener
	i64 u0x35699e346b73da54, ; 279 => org/xml/sax/DTDHandler
	i64 u0x35a3c9a7ba6d6d6d, ; 280 => crc6452ffdc5b34af3a0f/MauiMaterialDatePicker
	i64 u0x35e989807a64bcd9, ; 281 => java/lang/IllegalStateException
	i64 u0x3611feb7c92af67a, ; 282 => android/content/SharedPreferences$Editor
	i64 u0x3655063d24206f71, ; 283 => android/app/DatePickerDialog$OnDateSetListener
	i64 u0x3690c8ddd0de1650, ; 284 => android/util/Pair
	i64 u0x36919b6683653a07, ; 285 => crc6452ffdc5b34af3a0f/SwipeViewPager
	i64 u0x3695825e95d58a86, ; 286 => java/lang/ClassLoader
	i64 u0x36a21a5536d10d64, ; 287 => android/view/LayoutInflater
	i64 u0x37085a846c8e84e3, ; 288 => mono/internal/javax/microedition/khronos/egl/EGL10
	i64 u0x374e29f85377aa8d, ; 289 => androidx/activity/BackEventCompat
	i64 u0x37605836d2882b8e, ; 290 => androidx/collection/SparseArrayCompat
	i64 u0x37a602bf21b42ef7, ; 291 => crc6488302ad6e9e4df1a/MauiAppCompatActivity_PredictiveBackCallback
	i64 u0x37b71a054ebc0df3, ; 292 => android/animation/AnimatorListenerAdapter
	i64 u0x37c2da9e97cb47f0, ; 293 => android/text/method/KeyListener
	i64 u0x37ffea827354b6f0, ; 294 => androidx/core/graphics/ColorUtils
	i64 u0x38a041da7c763f23, ; 295 => android/view/animation/Animation$AnimationListener
	i64 u0x38a444992a5ec975, ; 296 => androidx/recyclerview/widget/GridLayoutManager
	i64 u0x38bd0b281100230c, ; 297 => androidx/recyclerview/widget/RecyclerView$OnItemTouchListener
	i64 u0x38bd389ef19106c6, ; 298 => com/microsoft/maui/PlatformDrawableStyle
	i64 u0x38efa7482f45a90d, ; 299 => crc640ec207abc449b2ca/CustomFrameLayout
	i64 u0x38f8abd8c74c4199, ; 300 => androidx/core/widget/CompoundButtonCompat
	i64 u0x3904a04f5caccc84, ; 301 => android/view/animation/AnimationUtils
	i64 u0x39598be8860f4637, ; 302 => androidx/fragment/app/FragmentHostCallback
	i64 u0x399255970a652898, ; 303 => android/view/View$DragShadowBuilder
	i64 u0x39f1c81500ddb55b, ; 304 => [F
	i64 u0x3a41684b04c2b377, ; 305 => android/text/Html$ImageGetter
	i64 u0x3a5f163c839674eb, ; 306 => crc6452ffdc5b34af3a0f/MauiPickerBase
	i64 u0x3a8127906692d290, ; 307 => android/graphics/Matrix
	i64 u0x3a8e7c9f52fffa08, ; 308 => android/text/method/DigitsKeyListener
	i64 u0x3a9763ffa94be147, ; 309 => crc6452ffdc5b34af3a0f/ImageGetter
	i64 u0x3ade0c7da62503ba, ; 310 => crc64338477404e88479c/PointerGestureHandler
	i64 u0x3b11e0d673467586, ; 311 => crc6411dcdb7368f69a57/MainActivity
	i64 u0x3b42d29f06c95015, ; 312 => android/view/accessibility/AccessibilityNodeInfo
	i64 u0x3b4546021c55bbd5, ; 313 => android/text/StaticLayout$Builder
	i64 u0x3b897751150d7c41, ; 314 => crc649ff77a65592e7d55/TabbedPageManager_TempView
	i64 u0x3ba7c9346eb127d6, ; 315 => crc6452ffdc5b34af3a0f/MaterialShapeableImageView
	i64 u0x3bbcf2fd26063dab, ; 316 => androidx/activity/result/ActivityResultRegistry
	i64 u0x3befb3da59a57d28, ; 317 => androidx/navigation/NavArgument
	i64 u0x3c18c839bfe28e25, ; 318 => crc648e35430423bd4943/SKGLSurfaceView
	i64 u0x3c26f488127fabb3, ; 319 => crc640ec207abc449b2ca/ShellContentFragment
	i64 u0x3c8dc40c6f1c0918, ; 320 => androidx/constraintlayout/motion/widget/MotionScene$Transition
	i64 u0x3cbc5ad3e546be58, ; 321 => crc64338477404e88479c/MultiPageFragmentStateAdapter_1
	i64 u0x3cd77bf1c083c801, ; 322 => androidx/activity/result/PickVisualMediaRequest
	i64 u0x3d6092225cb7ab79, ; 323 => crc64d03425a244440d8e/VirtualScrollViewWrapper
	i64 u0x3d671e7233f17019, ; 324 => crc64e1fb321c08285b90/CellAdapter
	i64 u0x3d6c541ff5df241e, ; 325 => android/view/contentcapture/ContentCaptureSession
	i64 u0x3e63d052c6c91768, ; 326 => android/graphics/drawable/shapes/RectShape
	i64 u0x3ea0e9f234b8572a, ; 327 => android/graphics/DashPathEffect
	i64 u0x3ef4d22bf3b2260b, ; 328 => android/webkit/WebResourceResponse
	i64 u0x3f97d8ee32f8b25b, ; 329 => android/view/ViewParent
	i64 u0x400d948c9d7f86fc, ; 330 => android/text/method/NumberKeyListener
	i64 u0x406e54c64b3bee74, ; 331 => android/runtime/JavaProxyThrowable
	i64 u0x40b96fc75df9616d, ; 332 => android/view/GestureDetector$OnGestureListener
	i64 u0x40c05cff47992547, ; 333 => android/view/ViewGroup
	i64 u0x40e478bf1fb132e1, ; 334 => crc64e1fb321c08285b90/TextCellRenderer_TextCellView
	i64 u0x4102c960330b5936, ; 335 => crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_TapGestureListener
	i64 u0x412d3dac9f7de53a, ; 336 => android/view/View$OnScrollChangeListener
	i64 u0x415e631ae10d9777, ; 337 => androidx/fragment/app/FragmentTransaction
	i64 u0x41ac0ab939dc266a, ; 338 => android/view/MenuItem$OnActionExpandListener
	i64 u0x41bebe9788d0065d, ; 339 => java/util/concurrent/Future
	i64 u0x41d091ef7039ab94, ; 340 => java/net/URLConnection
	i64 u0x4200205fa9e99af3, ; 341 => android/view/View$OnLongClickListener
	i64 u0x4209344bc1b095c1, ; 342 => java/net/ProtocolException
	i64 u0x42281d946d89f4bf, ; 343 => android/text/StaticLayout
	i64 u0x42ccc2c64993f27f, ; 344 => android/animation/ValueAnimator$AnimatorUpdateListener
	i64 u0x42e91d1f598314ca, ; 345 => android/database/DataSetObserver
	i64 u0x4326e660e16a4f2a, ; 346 => kotlin/jvm/functions/Function2
	i64 u0x439a14affe23e7c0, ; 347 => androidx/appcompat/view/ActionMode$Callback
	i64 u0x43b039b3078a25e0, ; 348 => androidx/viewpager/widget/PagerAdapter
	i64 u0x43ba70b2c2057ea7, ; 349 => androidx/constraintlayout/core/SolverVariable
	i64 u0x43bf06faa05dffed, ; 350 => androidx/loader/content/Loader
	i64 u0x440eda1cb69308a3, ; 351 => androidx/fragment/app/FragmentManager
	i64 u0x441028a345627265, ; 352 => androidx/viewpager2/widget/ViewPager2$PageTransformer
	i64 u0x447911f99b272892, ; 353 => androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback
	i64 u0x45cbc3db291fc315, ; 354 => com/google/android/material/internal/ScrimInsetsFrameLayout
	i64 u0x45e22fe78680c395, ; 355 => android/view/animation/BaseInterpolator
	i64 u0x45e88f6bf8474d57, ; 356 => crc64e53d2f592022988e/ConnectivityBroadcastReceiver
	i64 u0x461cbd479244c30e, ; 357 => androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup
	i64 u0x46471c60ac99f101, ; 358 => androidx/appcompat/view/menu/MenuItemImpl
	i64 u0x467a15a0e569d61d, ; 359 => com/google/android/material/textfield/TextInputEditText
	i64 u0x46d1db9e48980f43, ; 360 => androidx/browser/customtabs/CustomTabsIntent$Builder
	i64 u0x46e1b2de2b898e9e, ; 361 => crc6452ffdc5b34af3a0f/MauiMaterialTimePicker
	i64 u0x482246ca274ee68f, ; 362 => androidx/activity/contextaware/OnContextAvailableListener
	i64 u0x48e1abb584b78c94, ; 363 => java/io/Writer
	i64 u0x4976930bddc9561a, ; 364 => com/microsoft/maui/PlatformContentViewGroup
	i64 u0x4977e0b49ef8f851, ; 365 => com/google/android/material/datepicker/CalendarConstraints$Builder
	i64 u0x498ba0971d83ce0a, ; 366 => android/content/res/XmlResourceParser
	i64 u0x498bbf94c21599c2, ; 367 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat
	i64 u0x49f836b50dc30062, ; 368 => androidx/core/app/ComponentActivity$ExtraData
	i64 u0x4a1368574f17ef4a, ; 369 => crc6452ffdc5b34af3a0f/MauiLayerDrawable
	i64 u0x4a39213a97fe1b2f, ; 370 => java/net/ConnectException
	i64 u0x4a62077e41e01226, ; 371 => android/view/View$OnKeyListener
	i64 u0x4a658a424678118d, ; 372 => androidx/constraintlayout/core/motion/utils/SplineSet
	i64 u0x4aee09df55dd86b2, ; 373 => android/graphics/RadialGradient
	i64 u0x4b259e47b25e5c84, ; 374 => androidx/appcompat/view/menu/MenuPresenter$Callback
	i64 u0x4b9890541bbe42b9, ; 375 => android/text/SpannableStringBuilder
	i64 u0x4b9f25f301daddd8, ; 376 => androidx/core/view/ViewPropertyAnimatorListener
	i64 u0x4bc067aaf3d10a65, ; 377 => androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener
	i64 u0x4bc3254021830535, ; 378 => androidx/fragment/app/Fragment
	i64 u0x4c0f941e09b60a45, ; 379 => mono/androidx/navigation/NavController_OnDestinationChangedListenerImplementor
	i64 u0x4c3e8bbf51390507, ; 380 => android/graphics/Path$Direction
	i64 u0x4c6e9166f44886c9, ; 381 => androidx/recyclerview/widget/LinearLayoutManager
	i64 u0x4d3c4bca1c8dea14, ; 382 => kotlin/reflect/KTypeProjection
	i64 u0x4d42113f2af39c56, ; 383 => crc64338477404e88479c/GradientStrokeDrawable
	i64 u0x4d5913834f8ec110, ; 384 => android/content/DialogInterface
	i64 u0x4da4ac13d373d9d4, ; 385 => android/view/SurfaceHolder$Callback
	i64 u0x4de23e4f12b0e274, ; 386 => android/text/style/TypefaceSpan
	i64 u0x4e6ec1690cfd5ab7, ; 387 => androidx/fragment/app/FragmentOnAttachListener
	i64 u0x4e7e0c32a0c92595, ; 388 => android/animation/Animator
	i64 u0x4ee5d68bf049f647, ; 389 => android/graphics/PointF
	i64 u0x4f858ea9c9162f43, ; 390 => android/os/IBinder
	i64 u0x4fb6b2906496a2f4, ; 391 => crc645d80431ce5f73f11/ScrollHelper
	i64 u0x5000d515ab59fda0, ; 392 => mono/com/google/android/material/checkbox/MaterialCheckBox_OnCheckedStateChangedListenerImplementor
	i64 u0x50292cbe4e8d7a66, ; 393 => com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener
	i64 u0x505b1379ff157a72, ; 394 => android/view/Surface
	i64 u0x50a62bba94e12482, ; 395 => org/xml/sax/XMLReader
	i64 u0x50c99fed15830727, ; 396 => androidx/appcompat/graphics/drawable/DrawableWrapperCompat
	i64 u0x50d24ee440afc337, ; 397 => com/google/android/material/textfield/TextInputLayout
	i64 u0x50d702ac1a779d77, ; 398 => mono/android/content/DialogInterface_OnClickListenerImplementor
	i64 u0x50dc1d14cbccd085, ; 399 => androidx/core/widget/TextViewCompat
	i64 u0x510b4a194e70a8b9, ; 400 => android/webkit/WebChromeClient$FileChooserParams
	i64 u0x513e52254d0e24b4, ; 401 => android/graphics/drawable/shapes/OvalShape
	i64 u0x516bd5763f07d608, ; 402 => android/net/Uri
	i64 u0x5181b129b1a25949, ; 403 => java/lang/Class
	i64 u0x5184aae28f8d70df, ; 404 => android/text/TextDirectionHeuristic
	i64 u0x5238ad63b58da994, ; 405 => java/lang/ClassCastException
	i64 u0x525031aa556acae7, ; 406 => android/widget/ImageView$ScaleType
	i64 u0x5287354d65f6d922, ; 407 => crc648e35430423bd4943/SKGLSurfaceView_InternalRenderer
	i64 u0x529da4201fa0d461, ; 408 => net/dot/jni/internal/JavaProxyThrowable
	i64 u0x529e559bd64e4c22, ; 409 => javax/net/ssl/HttpsURLConnection
	i64 u0x52a862f1811707ab, ; 410 => android/graphics/drawable/PaintDrawable
	i64 u0x53358f28c966fd3d, ; 411 => androidx/recyclerview/widget/LinearSmoothScroller
	i64 u0x539bc77141b9d165, ; 412 => androidx/constraintlayout/core/parser/CLContainer
	i64 u0x53a75440048b66bb, ; 413 => mono/com/google/android/material/button/MaterialButton_OnCheckedChangeListenerImplementor
	i64 u0x53cee5bff10d5b09, ; 414 => androidx/lifecycle/SavedStateHandle
	i64 u0x53ead18b9df3fcb2, ; 415 => android/os/IBinder$FrozenStateChangeCallback
	i64 u0x53f1a1773a4ecbf7, ; 416 => android/content/res/Resources$Theme
	i64 u0x53f952e9c06f6806, ; 417 => androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry
	i64 u0x53ffea4cdfcba029, ; 418 => android/widget/CheckBox
	i64 u0x53fff212036ac456, ; 419 => javax/microedition/khronos/egl/EGL
	i64 u0x544c8e257663438d, ; 420 => crc648e35430423bd4943/SKGLTextureView_InternalRenderer
	i64 u0x548f9b5d4340cd16, ; 421 => android/webkit/WebChromeClient$CustomViewCallback
	i64 u0x54ac420c61df93e4, ; 422 => android/text/style/UnderlineSpan
	i64 u0x54c5d3387059fe2c, ; 423 => mono/android/view/View_OnClickListenerImplementor
	i64 u0x54c8b157aaa152c8, ; 424 => androidx/fragment/app/FragmentManager$BackStackEntry
	i64 u0x54f3fe7b69fcb0b9, ; 425 => androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener
	i64 u0x55146f8f69986e26, ; 426 => org/xml/sax/SAXException
	i64 u0x551ac881eb4466c0, ; 427 => java/lang/Number
	i64 u0x5583d0b8a719d478, ; 428 => com/google/android/material/navigation/NavigationBarView
	i64 u0x55ad657acdd3959a, ; 429 => javax/microedition/khronos/egl/EGLSurface
	i64 u0x55f72f5bdbb6740d, ; 430 => android/webkit/WebResourceRequest
	i64 u0x5607816bc4208b77, ; 431 => com/google/android/material/timepicker/MaterialTimePicker
	i64 u0x560a92597b121e00, ; 432 => [C
	i64 u0x56365290d5a06704, ; 433 => java/lang/LinkageError
	i64 u0x5666c9382435fd16, ; 434 => com/google/android/material/checkbox/MaterialCheckBox
	i64 u0x567e316d6f33b908, ; 435 => com/microsoft/maui/PlatformFontSpan
	i64 u0x567fec0de4828e4d, ; 436 => androidx/navigation/NavDestination
	i64 u0x5681ede87251094b, ; 437 => android/graphics/Point
	i64 u0x56b3097a5575b1b4, ; 438 => androidx/fragment/app/strictmode/FragmentStrictMode$Policy
	i64 u0x56b969a6299088b8, ; 439 => crc6452ffdc5b34af3a0f/MauiSwipeRefreshLayout
	i64 u0x56edd703570382fd, ; 440 => androidx/appcompat/app/AlertDialog_IDialogInterfaceOnCancelListenerImplementor
	i64 u0x5719cb7a45389d03, ; 441 => android/view/accessibility/AccessibilityRecord
	i64 u0x572c24ab8c2a9676, ; 442 => crc6488302ad6e9e4df1a/ImageLoaderResultCallback
	i64 u0x578880d170468cd0, ; 443 => com/google/android/material/datepicker/CompositeDateValidator
	i64 u0x578cde9a6ed73057, ; 444 => android/graphics/ColorFilter
	i64 u0x57fe4a40460344db, ; 445 => android/os/Build$VERSION
	i64 u0x586ab22a14755113, ; 446 => androidx/appcompat/app/ActionBar$Tab
	i64 u0x587b88a96aea462f, ; 447 => androidx/core/view/MenuItemCompat$OnActionExpandListener
	i64 u0x588dc256d5772acc, ; 448 => android/content/pm/Signature
	i64 u0x58a16f68a40a6aaa, ; 449 => androidx/loader/content/Loader$OnLoadCompleteListener
	i64 u0x58cef513210a5ef8, ; 450 => androidx/appcompat/widget/ScrollingTabContainerView
	i64 u0x58eaa41af58865c7, ; 451 => android/view/GestureDetector
	i64 u0x58f3414ff259c4b8, ; 452 => android/view/WindowManager
	i64 u0x5953ba6ba835be62, ; 453 => androidx/appcompat/widget/AppCompatRadioButton
	i64 u0x59c187e6ae5a875c, ; 454 => crc645d80431ce5f73f11/MauiRecyclerView_3
	i64 u0x5a0112c65ffedf51, ; 455 => crc64338477404e88479c/TapAndPanGestureDetector
	i64 u0x5a0481aecc8a3ce2, ; 456 => androidx/activity/ComponentActivity
	i64 u0x5a5635dd668bc66f, ; 457 => crc6452ffdc5b34af3a0f/MauiMaterialTextView
	i64 u0x5a6af884fe3c181e, ; 458 => android/os/Bundle
	i64 u0x5a77a96ff0678558, ; 459 => crc64b5e713d400f589b7/LinearGradientShaderFactory
	i64 u0x5a792352facc703d, ; 460 => android/view/ScaleGestureDetector
	i64 u0x5aeee04bda9a96eb, ; 461 => com/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener
	i64 u0x5b4122135dd0a9b0, ; 462 => androidx/recyclerview/widget/RecyclerView$AdapterDataObserver
	i64 u0x5b4fb71e2ebac7d6, ; 463 => androidx/coordinatorlayout/widget/CoordinatorLayout
	i64 u0x5b81bc1333f27da7, ; 464 => android/os/Environment
	i64 u0x5b905726d9bc975f, ; 465 => android/widget/TextView
	i64 u0x5bfd65ae1a6e6ffc, ; 466 => android/app/Activity
	i64 u0x5bff61abc9367a53, ; 467 => android/graphics/drawable/ColorDrawable
	i64 u0x5c2a60c822a3770a, ; 468 => android/view/Choreographer
	i64 u0x5c654b241f6531ca, ; 469 => androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat
	i64 u0x5c9a08d12cd9a5b9, ; 470 => android/view/ActionProvider
	i64 u0x5cba207f014f46ab, ; 471 => kotlin/jvm/functions/Function0
	i64 u0x5d89d4b8c5a3d9db, ; 472 => crc64338477404e88479c/DragAndDropGestureHandler_CustomLocalStateData
	i64 u0x5d8aaf4e9dc456c1, ; 473 => crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollListener
	i64 u0x5ddf7f807cfc0078, ; 474 => androidx/drawerlayout/widget/DrawerLayout$DrawerListener
	i64 u0x5e1c513312ebc1b3, ; 475 => android/view/KeyEvent
	i64 u0x5e38b925960b7be9, ; 476 => android/graphics/Rect
	i64 u0x5ee70ac3ebe949b0, ; 477 => androidx/appcompat/app/AlertDialog
	i64 u0x5f39f0323818069b, ; 478 => androidx/constraintlayout/core/widgets/analyzer/WidgetRun$RunType
	i64 u0x5f5a9fc3430795a4, ; 479 => android/content/ContextWrapper
	i64 u0x5f7e709faf8646e0, ; 480 => java/lang/Short
	i64 u0x5ffcbd49c47f6b92, ; 481 => androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia
	i64 u0x6026ccdf174d8a44, ; 482 => androidx/fragment/app/Fragment$SavedState
	i64 u0x60512d5bcf66b69d, ; 483 => crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog
	i64 u0x6052034b1fd2f322, ; 484 => mono/androidx/viewpager/widget/ViewPager_OnAdapterChangeListenerImplementor
	i64 u0x606c0552cf86ec9a, ; 485 => androidx/recyclerview/widget/PagerSnapHelper
	i64 u0x60758c46d2753a9b, ; 486 => com/microsoft/maui/PlatformAppCompatTextView
	i64 u0x60f4eef2e292de33, ; 487 => android/graphics/LinearGradient
	i64 u0x61030996527b4bbc, ; 488 => android/app/UiModeManager
	i64 u0x61183bfd8b6bd8fc, ; 489 => crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter
	i64 u0x612a41da6ab82674, ; 490 => crc6452ffdc5b34af3a0f/NavigationRootManager_ElementBasedFragment
	i64 u0x61428f9f249ac534, ; 491 => [Z
	i64 u0x6149cc868c1eff6d, ; 492 => android/view/SurfaceControlInputReceiver
	i64 u0x61a8c6a1508364ec, ; 493 => androidx/constraintlayout/core/widgets/Guideline
	i64 u0x61e294aa76550052, ; 494 => java/util/Comparator
	i64 u0x620acfa7c9394d4b, ; 495 => androidx/customview/widget/Openable
	i64 u0x6219335ac57fb821, ; 496 => java/io/Serializable
	i64 u0x6220c7ea6623515a, ; 497 => com/google/android/material/shape/CornerTreatment
	i64 u0x6260a9d5dac2c97c, ; 498 => androidx/core/view/ViewStructureCompat
	i64 u0x6298165c6bad7ccc, ; 499 => com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener
	i64 u0x62daf35c931c09d6, ; 500 => android/content/BroadcastReceiver
	i64 u0x632306ed61138328, ; 501 => android/widget/FrameLayout$LayoutParams
	i64 u0x632b2c8978b75d3a, ; 502 => androidx/browser/customtabs/CustomTabsIntent
	i64 u0x632b7579f7506f9f, ; 503 => androidx/constraintlayout/widget/ConstraintSet$Layout
	i64 u0x6341d902373b98e2, ; 504 => com/google/android/material/tabs/TabLayout$Tab
	i64 u0x6386b0e4fb419087, ; 505 => androidx/constraintlayout/core/parser/CLElement
	i64 u0x6398dbf9569985fe, ; 506 => androidx/recyclerview/widget/RecyclerView$LayoutManager
	i64 u0x63a4d78ba35c4679, ; 507 => androidx/core/view/ActionProvider$SubUiVisibilityListener
	i64 u0x6408578172862f8d, ; 508 => java/lang/Void
	i64 u0x64b068dd4783bc6b, ; 509 => androidx/appcompat/widget/SearchView$OnQueryTextListener
	i64 u0x6517c35353b9c5e6, ; 510 => crc6452ffdc5b34af3a0f/ScopedFragment
	i64 u0x6531c3e6b4a10d86, ; 511 => android/app/AlertDialog$Builder
	i64 u0x6586889e8594dad8, ; 512 => android/widget/BaseAdapter
	i64 u0x658dbda6541675f0, ; 513 => android/graphics/Paint$FontMetricsInt
	i64 u0x659c2abe67a29887, ; 514 => java/lang/Iterable
	i64 u0x65b48068a8beab4c, ; 515 => org/xmlpull/v1/XmlPullParserException
	i64 u0x65baeaa0a07e3e53, ; 516 => androidx/constraintlayout/core/widgets/ConstraintWidget$DimensionBehaviour
	i64 u0x65f6b14b7e978927, ; 517 => java/io/IOException
	i64 u0x665e90753f8d897c, ; 518 => androidx/core/view/accessibility/AccessibilityNodeProviderCompat
	i64 u0x665f83e363ae9dac, ; 519 => android/graphics/Shader
	i64 u0x667b50f3f2edbb73, ; 520 => android/graphics/drawable/ShapeDrawable$ShaderFactory
	i64 u0x671f54a9833660b9, ; 521 => com/google/android/material/slider/Slider
	i64 u0x6764a13a5d25a65c, ; 522 => androidx/recyclerview/widget/RecyclerView$ItemDecoration
	i64 u0x67765cb3732f0b32, ; 523 => android/text/Layout$Alignment
	i64 u0x67dc7ca4607a2fb3, ; 524 => crc6452ffdc5b34af3a0f/MauiHybridWebViewClient
	i64 u0x683b34ba77d878ed, ; 525 => java/util/concurrent/TimeUnit
	i64 u0x683ec3c5964ae14b, ; 526 => android/view/MenuItem$OnMenuItemClickListener
	i64 u0x6855fe4074b200b4, ; 527 => crc64b5e713d400f589b7/RadialGradientShaderFactory
	i64 u0x6890915f17dcdf32, ; 528 => android/graphics/Bitmap$CompressFormat
	i64 u0x68ac1b9ebadea92e, ; 529 => com/google/android/material/elevation/ElevationOverlayProvider
	i64 u0x68b44b76762752b2, ; 530 => android/app/DatePickerDialog
	i64 u0x68cf9abeceb59cea, ; 531 => androidx/core/text/PrecomputedTextCompat
	i64 u0x6922efe928410687, ; 532 => crc64e1fb321c08285b90/ListViewRenderer
	i64 u0x698099bd1c6d8d21, ; 533 => crc64e1fb321c08285b90/ConditionalFocusLayout
	i64 u0x6a38c6c5c11ae340, ; 534 => crc6452ffdc5b34af3a0f/StepperHandlerHolder
	i64 u0x6a3a3a876eb5035e, ; 535 => androidx/constraintlayout/motion/widget/DesignTool
	i64 u0x6aa7d9af28b4551f, ; 536 => java/net/SocketTimeoutException
	i64 u0x6adf1754236db113, ; 537 => androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback
	i64 u0x6b03329dfc544596, ; 538 => crc6452ffdc5b34af3a0f/MauiWebView
	i64 u0x6b51aa65df315197, ; 539 => com/google/android/material/appbar/HeaderScrollingViewBehavior
	i64 u0x6b6e62f3c48710bf, ; 540 => androidx/navigation/NavInflater
	i64 u0x6bb31a092bd1feb9, ; 541 => androidx/recyclerview/widget/OrientationHelper
	i64 u0x6bb600235e010d5b, ; 542 => android/view/KeyboardShortcutInfo
	i64 u0x6be9c486e045423d, ; 543 => com/google/android/material/appbar/AppBarLayout
	i64 u0x6bed14024a62c9d6, ; 544 => androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy
	i64 u0x6bf4e69d043f6219, ; 545 => androidx/recyclerview/widget/RecyclerView$State
	i64 u0x6c87c98e7c02707b, ; 546 => androidx/viewpager2/widget/ViewPager2
	i64 u0x6c9ebc339853fa5a, ; 547 => androidx/recyclerview/widget/RecyclerView$RecycledViewPool
	i64 u0x6cc1bfc82410e191, ; 548 => androidx/constraintlayout/core/motion/utils/KeyFrameArray
	i64 u0x6cdc9f09e863b924, ; 549 => crc64d03425a244440d8e/VirtualScrollViewHolder
	i64 u0x6d5687238e2037cb, ; 550 => android/text/TextUtils
	i64 u0x6d6e4849a9c9cd73, ; 551 => androidx/fragment/app/FragmentContainerView
	i64 u0x6d736771e9774ab2, ; 552 => androidx/core/view/WindowInsetsAnimationControllerCompat
	i64 u0x6d8563e2c8dc87e1, ; 553 => androidx/constraintlayout/motion/widget/MotionLayout$TransitionListener
	i64 u0x6dbc029eb41711b7, ; 554 => crc6452ffdc5b34af3a0f/WrapperView
	i64 u0x6dbcd0082585a8fa, ; 555 => androidx/appcompat/app/ActionBar$LayoutParams
	i64 u0x6dc0577159300216, ; 556 => androidx/appcompat/widget/TooltipCompat
	i64 u0x6e08471d92d44bae, ; 557 => kotlinx/serialization/SerializationStrategy
	i64 u0x6e0fb15bd0f04d15, ; 558 => java/lang/StackTraceElement
	i64 u0x6e5d338a24aafe63, ; 559 => crc6452ffdc5b34af3a0f/NavigationViewFragment
	i64 u0x6e64d524730b0605, ; 560 => androidx/navigation/NavGraph
	i64 u0x6ea4b64ad16a7f22, ; 561 => crc640ec207abc449b2ca/RecyclerViewContainer
	i64 u0x6ef4975bdb7af18f, ; 562 => android/view/MotionEvent
	i64 u0x6ef7816e17e24358, ; 563 => android/graphics/Canvas
	i64 u0x6f2c25bc76a30eb3, ; 564 => mono/android/app/TimePickerDialog_OnTimeSetListenerImplementor
	i64 u0x6f367981e1022aa2, ; 565 => com/google/android/material/progressindicator/LinearProgressIndicator
	i64 u0x6f613a87c77307d0, ; 566 => crc645d80431ce5f73f11/MauiCarouselRecyclerView_CarouselViewOnGlobalLayoutListener
	i64 u0x6f7d2d169e2ce1a7, ; 567 => androidx/core/view/ActionProvider$VisibilityListener
	i64 u0x6fc88779b51adf4a, ; 568 => crc645d80431ce5f73f11/CenterSnapHelper
	i64 u0x6ff236a19c39d939, ; 569 => crc645d80431ce5f73f11/NongreedySnapHelper_InitialScrollListener
	i64 u0x700da72fda7f1d48, ; 570 => androidx/navigation/NavDirections
	i64 u0x70119df59a49b73c, ; 571 => android/text/style/SubscriptSpan
	i64 u0x703efa6e1ccb459a, ; 572 => android/window/TrustedPresentationThresholds
	i64 u0x7051eff2058593fd, ; 573 => kotlinx/coroutines/flow/StateFlow
	i64 u0x7099dcd62c409c90, ; 574 => androidx/recyclerview/widget/RecyclerView$SmoothScroller
	i64 u0x714152b8b4c7f7d6, ; 575 => java/security/KeyFactory
	i64 u0x715a86841a0ffdfc, ; 576 => android/graphics/drawable/DrawableWrapper
	i64 u0x71a366471b83c5b5, ; 577 => android/graphics/PorterDuff$Mode
	i64 u0x71fd27294bda99ec, ; 578 => crc64e1fb321c08285b90/ListViewRenderer_ListViewScrollDetector
	i64 u0x720cd712e1248c34, ; 579 => java/util/Iterator
	i64 u0x72250d9fc64488cb, ; 580 => crc6452ffdc5b34af3a0f/MauiTextView
	i64 u0x7263818030e7e9ae, ; 581 => android/app/Application$ActivityLifecycleCallbacks
	i64 u0x7277a93836a4600e, ; 582 => androidx/core/content/FileProvider
	i64 u0x72891d9bc06c0558, ; 583 => androidx/core/view/WindowInsetsCompat$Builder
	i64 u0x72902a32c8eefca5, ; 584 => mono/androidx/fragment/app/FragmentManager_OnBackStackChangedListenerImplementor
	i64 u0x72a1f916524f134d, ; 585 => android/graphics/MaskFilter
	i64 u0x72eebb0413ddcb57, ; 586 => androidx/core/view/MenuProvider
	i64 u0x72f2a1098fdc8e8d, ; 587 => androidx/core/view/ScrollingView
	i64 u0x731d258e71c0cf1e, ; 588 => java/lang/Appendable
	i64 u0x733b91fe6ad98558, ; 589 => java/util/SequencedCollection
	i64 u0x734d10277a2fa3c8, ; 590 => crc6452ffdc5b34af3a0f/ContainerView
	i64 u0x7366b72149b10768, ; 591 => androidx/appcompat/app/AlertDialog_IDialogInterfaceOnClickListenerImplementor
	i64 u0x7367a2232d18a62a, ; 592 => java/lang/AbstractStringBuilder
	i64 u0x73e318a585bfc2e1, ; 593 => androidx/navigation/fragment/FragmentNavigator
	i64 u0x742016c9b209dd21, ; 594 => crc64338477404e88479c/GenericMenuClickListener
	i64 u0x743159d15a9fde1b, ; 595 => androidx/constraintlayout/core/state/Interpolator
	i64 u0x7479ea02a09f8502, ; 596 => com/google/android/material/datepicker/DayViewDecorator
	i64 u0x74fec31fac75a39b, ; 597 => android/os/Message
	i64 u0x75106b52d2e6f9bb, ; 598 => microsoft/maui/platform/MauiNavHostFragment
	i64 u0x7522945af31b2b2c, ; 599 => crc649ff77a65592e7d55/TabbedPageManager_Listeners
	i64 u0x75591c18ddf5e52d, ; 600 => mono/android/TypeManager
	i64 u0x758e747918ee4557, ; 601 => androidx/constraintlayout/core/motion/CustomAttribute
	i64 u0x75a8e484d572136c, ; 602 => androidx/core/view/PointerIconCompat
	i64 u0x75c0676a362007df, ; 603 => android/view/ScaleGestureDetector$OnScaleGestureListener
	i64 u0x75c5771f2c4153c9, ; 604 => android/graphics/BlurMaskFilter$Blur
	i64 u0x76011f516f0fd1fa, ; 605 => kotlin/reflect/KType
	i64 u0x7618d20d66679b07, ; 606 => android/view/ActionMode$Callback
	i64 u0x761f7e1b6e4804f9, ; 607 => androidx/lifecycle/viewmodel/CreationExtras
	i64 u0x763b0c46a0d100da, ; 608 => crc640ec207abc449b2ca/ShellFragmentContainer
	i64 u0x763c2670ea45f55c, ; 609 => android/graphics/drawable/Drawable
	i64 u0x7642668f145453e5, ; 610 => androidx/constraintlayout/motion/widget/MotionScene$Transition$TransitionOnClick
	i64 u0x7672ff526305decc, ; 611 => kotlin/coroutines/CoroutineContext
	i64 u0x769858d73eac9d5a, ; 612 => android/widget/AdapterView$OnItemSelectedListener
	i64 u0x7699e204374e476e, ; 613 => crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ElementViewHolder
	i64 u0x76cbd2104dd555ed, ; 614 => android/content/Context
	i64 u0x76cd544434e023e9, ; 615 => android/widget/AbsoluteLayout
	i64 u0x775f4b008c098a1a, ; 616 => androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat
	i64 u0x776fac8615206e88, ; 617 => crc6468b6408a11370c2f/WebAuthenticatorIntermediateActivity
	i64 u0x778cfba384f8d504, ; 618 => androidx/viewpager2/adapter/FragmentStateAdapter
	i64 u0x77e17daf4f2798d3, ; 619 => androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener
	i64 u0x77f013f4840c6e9d, ; 620 => android/widget/SeekBar$OnSeekBarChangeListener
	i64 u0x782ecc3f7b0f1702, ; 621 => crc6452ffdc5b34af3a0f/BorderDrawable
	i64 u0x786e5a40bb3c74ca, ; 622 => android/webkit/ValueCallback
	i64 u0x78a8a09e70ef45d0, ; 623 => androidx/lifecycle/LifecycleObserver
	i64 u0x78bd50b8041f8ec3, ; 624 => android/text/style/StyleSpan
	i64 u0x78f85ce39df68ca7, ; 625 => androidx/activity/OnBackPressedDispatcher
	i64 u0x790004a16b482410, ; 626 => kotlinx/coroutines/flow/SharedFlow
	i64 u0x79010cb7f8e68c03, ; 627 => androidx/core/app/SharedElementCallback
	i64 u0x7923685decfc70fb, ; 628 => mono/android/widget/CompoundButton_OnCheckedChangeListenerImplementor
	i64 u0x794945e513b3eb18, ; 629 => crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ShellLinearLayout
	i64 u0x7977deebacec08ab, ; 630 => androidx/activity/ComponentDialog
	i64 u0x7988fa0f526a36f4, ; 631 => mono/androidx/recyclerview/widget/RecyclerView_OnItemTouchListenerImplementor
	i64 u0x799e5cf8387079f0, ; 632 => android/text/format/DateFormat
	i64 u0x79b8e6ed4e0962cc, ; 633 => android/webkit/WebView
	i64 u0x7a5d42aa9daae09b, ; 634 => crc645d80431ce5f73f11/ItemContentView
	i64 u0x7b20a8c72b4caa3d, ; 635 => crc64338477404e88479c/ModalNavigationManager_ModalFragment
	i64 u0x7b3aeb75b65cbd49, ; 636 => java/security/spec/PKCS8EncodedKeySpec
	i64 u0x7b56b4292dd91c4f, ; 637 => androidx/appcompat/app/ActionBar$OnMenuVisibilityListener
	i64 u0x7b5e26b8bd96b3c1, ; 638 => androidx/constraintlayout/motion/widget/MotionLayout
	i64 u0x7b7af49dc7612e19, ; 639 => com/google/android/material/bottomnavigation/BottomNavigationMenuView
	i64 u0x7b8092c4b75aeeb1, ; 640 => crc648e35430423bd4943/SKGLTextureViewRenderer
	i64 u0x7b8a450ef3d3c146, ; 641 => androidx/core/view/WindowInsetsAnimationCompat
	i64 u0x7b90c42bde036cae, ; 642 => [I
	i64 u0x7b925bdca68a0101, ; 643 => java/util/ArrayList
	i64 u0x7bc72d027e66ad3c, ; 644 => android/view/Display
	i64 u0x7c1673b9316b0099, ; 645 => androidx/constraintlayout/core/widgets/ConstraintWidgetContainer
	i64 u0x7c399b8939d0b28d, ; 646 => crc64e1fb321c08285b90/VisualElementRenderer_1
	i64 u0x7c7faeb6417d1cf5, ; 647 => crc6411dcdb7368f69a57/MainApplication
	i64 u0x7c93df30f68cf9a7, ; 648 => javax/security/auth/Subject
	i64 u0x7d1282be62fee357, ; 649 => android/text/Layout
	i64 u0x7d2c987ae4cd1b0a, ; 650 => androidx/appcompat/app/AppCompatDelegate
	i64 u0x7d8f1e430aa19c68, ; 651 => android/content/ContentProvider
	i64 u0x7dff4c2d4c028447, ; 652 => androidx/appcompat/widget/SearchView$OnCloseListener
	i64 u0x7e0053f5a1f97282, ; 653 => android/util/StateSet
	i64 u0x7e201ad40955df46, ; 654 => android/os/Parcel
	i64 u0x7e6385a92572b003, ; 655 => com/microsoft/maui/PlatformShadowDrawable
	i64 u0x7eaadfc0d327456a, ; 656 => crc6452ffdc5b34af3a0f/MauiStepper
	i64 u0x7ef93854923e0913, ; 657 => java/util/Locale
	i64 u0x7f0d7baf92a81e22, ; 658 => androidx/viewpager/widget/ViewPager$PageTransformer
	i64 u0x7f486b0eaf366c11, ; 659 => android/view/TextureView
	i64 u0x7fc6286783d5249d, ; 660 => java/security/Key
	i64 u0x7fd0c0cbdc4f6c31, ; 661 => crc645d80431ce5f73f11/StartSnapHelper
	i64 u0x7fd6b531797aa365, ; 662 => java/net/URL
	i64 u0x803c00108539f471, ; 663 => androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener
	i64 u0x80432019a140a7de, ; 664 => androidx/constraintlayout/core/motion/utils/ViewState
	i64 u0x8087343f088cdd62, ; 665 => kotlinx/serialization/descriptors/SerialKind
	i64 u0x809e3b051f381ee7, ; 666 => java/lang/StringBuilder
	i64 u0x80b2eff68480f860, ; 667 => androidx/core/app/ComponentActivity
	i64 u0x811a6571399defdf, ; 668 => android/view/ViewTreeObserver
	i64 u0x816611be5081e6a6, ; 669 => androidx/loader/content/Loader$OnLoadCanceledListener
	i64 u0x81b9feefc4c8a54b, ; 670 => android/graphics/drawable/AnimationDrawable
	i64 u0x81d27deb13dd0560, ; 671 => android/graphics/RenderNode
	i64 u0x823c54a67f346ebd, ; 672 => android/view/ViewGroup$OnHierarchyChangeListener
	i64 u0x82437651e84d8ef1, ; 673 => mono/androidx/appcompat/widget/SearchView_OnSuggestionListenerImplementor
	i64 u0x82812fcd2419589e, ; 674 => crc6452ffdc5b34af3a0f/MauiMaterialContextThemeWrapper
	i64 u0x82d156baaac6b271, ; 675 => com/google/android/material/button/MaterialButton
	i64 u0x82d4b802f5f16be5, ; 676 => androidx/core/view/ContentInfoCompat
	i64 u0x831ac2299215129e, ; 677 => android/text/style/ClickableSpan
	i64 u0x8382b117e5ce1b08, ; 678 => crc64fcf28c0e24b4cc31/ToolbarHandler_ProcessBackClick
	i64 u0x8389777d2cbf57e8, ; 679 => kotlin/jvm/internal/markers/KMappedMarker
	i64 u0x8407971d2e654189, ; 680 => androidx/core/view/contentcapture/ContentCaptureSessionCompat
	i64 u0x840a6a76b711c7dd, ; 681 => androidx/constraintlayout/core/motion/Motion
	i64 u0x845e6e1514e48411, ; 682 => com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener
	i64 u0x84847e4e3d1decde, ; 683 => android/graphics/drawable/Animatable
	i64 u0x849891cbd238b929, ; 684 => crc6452ffdc5b34af3a0f/MauiPageControl_TEditClickListener
	i64 u0x84a0e1080b630a71, ; 685 => android/util/TypedValue
	i64 u0x84de4b691bbece02, ; 686 => android/view/WindowInsetsAnimation$Bounds
	i64 u0x84f94178aab6cc34, ; 687 => java/lang/CharSequence
	i64 u0x851714794ae293d4, ; 688 => android/content/ContentValues
	i64 u0x852b5457ebdd5c87, ; 689 => android/view/ViewGroup$LayoutParams
	i64 u0x85484318643883ec, ; 690 => mono/androidx/swiperefreshlayout/widget/SwipeRefreshLayout_OnRefreshListenerImplementor
	i64 u0x85928bf84afcf5c1, ; 691 => android/text/style/LineHeightSpan
	i64 u0x85f0f67c9a393c74, ; 692 => mono/androidx/core/view/ActionProvider_VisibilityListenerImplementor
	i64 u0x8630444b8c4fb189, ; 693 => crc640ec207abc449b2ca/ShellSectionRenderer
	i64 u0x8757d6a5a0083426, ; 694 => mono/androidx/fragment/app/FragmentOnAttachListenerImplementor
	i64 u0x875d6bbca3d5d28f, ; 695 => androidx/constraintlayout/widget/ConstraintHelper
	i64 u0x8817ebe79901b58b, ; 696 => androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener
	i64 u0x888700b03d541d93, ; 697 => java/lang/RuntimeException
	i64 u0x889cf012a76d5159, ; 698 => crc6452ffdc5b34af3a0f/MauiTimePicker
	i64 u0x88d027fbb4f87dfb, ; 699 => crc64fcf28c0e24b4cc31/MaterialDatePickerPositiveButtonClickListener
	i64 u0x88f7510c649f4a97, ; 700 => java/io/InputStream
	i64 u0x89075b3bfcc2503c, ; 701 => androidx/constraintlayout/core/widgets/ConstraintWidget
	i64 u0x89573b2343b833d9, ; 702 => crc6452ffdc5b34af3a0f/MauiBoxView
	i64 u0x895c33d930fba4ec, ; 703 => crc640ec207abc449b2ca/ShellFragmentStateAdapter
	i64 u0x896dd3f945a64fd8, ; 704 => kotlinx/serialization/descriptors/SerialDescriptor
	i64 u0x89b4e5207bc2bd03, ; 705 => crc64e1fb321c08285b90/ViewRenderer_2
	i64 u0x89bb78ecf66b1453, ; 706 => android/view/SurfaceControl
	i64 u0x89dd9f6b9a07e7dc, ; 707 => crc6452ffdc5b34af3a0f/MauiMaterialButton
	i64 u0x8a1490d8574c80bb, ; 708 => com/google/android/material/appbar/AppBarLayout$BaseBehavior
	i64 u0x8a1927818aa18084, ; 709 => javax/net/ssl/KeyManager
	i64 u0x8a3ea3c274e8ce68, ; 710 => java/lang/Character
	i64 u0x8a5349863088c262, ; 711 => androidx/appcompat/app/ActionBarDrawerToggle
	i64 u0x8a6d217b35a9e388, ; 712 => android/app/TimePickerDialog$OnTimeSetListener
	i64 u0x8a827f97b9e96017, ; 713 => crc64ba438d8f48cf7e75/ActivityLifecycleContextListener
	i64 u0x8a89060c7bb2fa66, ; 714 => crc6452ffdc5b34af3a0f/MauiShapeView
	i64 u0x8abed19b023ffa85, ; 715 => androidx/core/util/Pair
	i64 u0x8b2f888841c5c2b9, ; 716 => com/google/android/material/radiobutton/MaterialRadioButton
	i64 u0x8bac73d090fe4cc3, ; 717 => androidx/constraintlayout/widget/ConstraintLayout
	i64 u0x8bc84b37d30c7ba0, ; 718 => android/widget/ImageButton
	i64 u0x8c3a0f4db511bb6f, ; 719 => com/google/android/material/datepicker/DateSelector
	i64 u0x8c77114d6dcd93fe, ; 720 => java/util/function/Function
	i64 u0x8c92f6338e96a4a1, ; 721 => com/google/android/material/navigation/NavigationView
	i64 u0x8c9cbedbb1657afd, ; 722 => android/content/pm/ApplicationInfo
	i64 u0x8ce61e47a9725bab, ; 723 => androidx/recyclerview/widget/RecyclerView$Adapter
	i64 u0x8d02bdee4d42aad5, ; 724 => androidx/lifecycle/ViewModelStoreOwner
	i64 u0x8d336818f5dae75a, ; 725 => androidx/recyclerview/widget/RecyclerView
	i64 u0x8d3ef13fbeef669c, ; 726 => androidx/appcompat/view/menu/MenuBuilder$Callback
	i64 u0x8dde213f6a8ff31c, ; 727 => crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_HeaderContainer
	i64 u0x8df3e8c200a502d7, ; 728 => crc64338477404e88479c/ControlsAccessibilityDelegate
	i64 u0x8e795a0bfb2fe84b, ; 729 => androidx/core/os/LocaleListCompat
	i64 u0x8e7a7278f27efaf0, ; 730 => crc6452ffdc5b34af3a0f/FragmentManagerExtensions_CallBacks
	i64 u0x8e80a8cd4be83f8c, ; 731 => android/view/ActionMode
	i64 u0x8edc03d0fbc0b44f, ; 732 => crc64d03425a244440d8e/VirtualScrollRecyclerViewAdapter
	i64 u0x8eedeff2522abc60, ; 733 => kotlinx/serialization/encoding/CompositeDecoder$Companion
	i64 u0x8ef620892da8a06a, ; 734 => android/view/MenuInflater
	i64 u0x8f0cb47bdce20841, ; 735 => android/text/Spanned
	i64 u0x8f51766d700c2991, ; 736 => crc645d80431ce5f73f11/GridLayoutSpanSizeLookup
	i64 u0x8f5224f15feb918a, ; 737 => crc64fcf28c0e24b4cc31/SwitchHandler_CheckedChangeListener
	i64 u0x8f6070b59054e406, ; 738 => androidx/core/view/OnApplyWindowInsetsListener
	i64 u0x8fc41936751c807d, ; 739 => crc645d80431ce5f73f11/CarouselViewAdapter_2
	i64 u0x907300d9cadf3d62, ; 740 => java/util/Set
	i64 u0x90875a962d9dd3e6, ; 741 => androidx/constraintlayout/widget/ConstraintAttribute
	i64 u0x90b4aeb45636cd6a, ; 742 => mono/android/runtime/OutputStreamAdapter
	i64 u0x90b7a39fee5a38a1, ; 743 => crc64fcf28c0e24b4cc31/SliderHandler_SeekBarChangeListener
	i64 u0x90c66f160d69bbf7, ; 744 => android/text/style/BulletSpan
	i64 u0x912b555aa0007288, ; 745 => android/view/ViewManager
	i64 u0x91a425bf3895b3b4, ; 746 => androidx/constraintlayout/widget/ConstraintLayoutStates
	i64 u0x91ac1369bd870c7b, ; 747 => androidx/constraintlayout/motion/widget/KeyFrames
	i64 u0x92188d393e2af2d2, ; 748 => java/lang/Throwable
	i64 u0x924fb937aac4a5a0, ; 749 => crc6488302ad6e9e4df1a/ImageLoaderCallback
	i64 u0x92b59c839bc46278, ; 750 => java/lang/Thread
	i64 u0x92e0260f69f10ee8, ; 751 => androidx/browser/customtabs/CustomTabsSession
	i64 u0x92e4e1723cdc7775, ; 752 => androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia
	i64 u0x935d88e2c2e5941f, ; 753 => crc6488302ad6e9e4df1a/MauiApplication
	i64 u0x93624b42fb99551b, ; 754 => android/widget/Filter
	i64 u0x93ac957223ce8c40, ; 755 => crc640a8d9a12ddbf2cf2/EnergySaverBroadcastReceiver
	i64 u0x943a2b2e5130aba3, ; 756 => java/util/function/ToDoubleFunction
	i64 u0x9461b0401dbcf96c, ; 757 => android/app/Dialog
	i64 u0x94ab6271293e91f4, ; 758 => android/text/style/StrikethroughSpan
	i64 u0x94efbff2cfad32eb, ; 759 => com/microsoft/maui/PlatformPaintType
	i64 u0x951aa313de8b041c, ; 760 => crc64338477404e88479c/MauiViewPager
	i64 u0x9584fc24c466e188, ; 761 => android/graphics/Paint$Cap
	i64 u0x95c6d492a4ac517a, ; 762 => com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate
	i64 u0x965bfaf1ff1da014, ; 763 => java/lang/ReflectiveOperationException
	i64 u0x96cf68019297d3dd, ; 764 => mono/android/content/DialogInterface_OnDismissListenerImplementor
	i64 u0x9776d2ad269f8528, ; 765 => com/google/android/material/internal/StaticLayoutBuilderConfigurer
	i64 u0x97ada2c2479a9b60, ; 766 => kotlin/reflect/KVisibility
	i64 u0x97c9d63fd14dcde7, ; 767 => android/widget/FilterQueryProvider
	i64 u0x97e2e9121179cb48, ; 768 => android/graphics/SurfaceTexture
	i64 u0x97ec84fca1b732f0, ; 769 => mono/androidx/core/widget/NestedScrollView_OnScrollChangeListenerImplementor
	i64 u0x98378f497bdf7c5a, ; 770 => crc6452ffdc5b34af3a0f/MauiMaterialEditText
	i64 u0x9858654a6a15b73f, ; 771 => crc645d80431ce5f73f11/StartSingleSnapHelper
	i64 u0x988101eb35e8c40e, ; 772 => androidx/core/view/AccessibilityDelegateCompat
	i64 u0x9891a3a06e139546, ; 773 => androidx/navigation/ui/AppBarConfiguration$OnNavigateUpListener
	i64 u0x98ba110c6c57da31, ; 774 => java/lang/Float
	i64 u0x98c586f56c023bec, ; 775 => android/graphics/Bitmap$Config
	i64 u0x98ff485da7f0266f, ; 776 => com/google/android/material/imageview/ShapeableImageView
	i64 u0x9908090bdf73918a, ; 777 => androidx/lifecycle/Lifecycle
	i64 u0x990d68d24a8a5d1f, ; 778 => android/text/style/ParagraphStyle
	i64 u0x99436d5f935363e6, ; 779 => android/opengl/GLES10
	i64 u0x9944d918322ff885, ; 780 => crc648e35430423bd4943/GLTextureView
	i64 u0x995f02becc4146fe, ; 781 => android/content/ClipData
	i64 u0x99b33eef56a133ef, ; 782 => androidx/constraintlayout/core/Cache
	i64 u0x99b4bc4a856dc9da, ; 783 => android/content/pm/PackageManager
	i64 u0x99b7cd2063ef4ecb, ; 784 => androidx/constraintlayout/widget/ConstraintsChangedListener
	i64 u0x99df91bab800c287, ; 785 => mono/android/runtime/InputStreamAdapter
	i64 u0x9a23c2d41060f81e, ; 786 => java/io/File
	i64 u0x9a3050da9641e7c4, ; 787 => crc6452ffdc5b34af3a0f/MauiDatePicker
	i64 u0x9a55c691985b1ff7, ; 788 => android/os/Parcelable$Creator
	i64 u0x9a68fa465ca8abf9, ; 789 => java/io/FileDescriptor
	i64 u0x9aa41561f43f196c, ; 790 => androidx/constraintlayout/core/widgets/analyzer/HorizontalWidgetRun
	i64 u0x9ac69d3609e70422, ; 791 => crc64d03425a244440d8e/VirtualScrollRecyclerView
	i64 u0x9baa5d4afdfeb64a, ; 792 => androidx/navigation/NavDeepLinkRequest
	i64 u0x9babc3bd2b21d8ad, ; 793 => crc6452ffdc5b34af3a0f/LocalizedDigitsKeyListener
	i64 u0x9c437fa042ccf440, ; 794 => androidx/savedstate/SavedStateRegistry$SavedStateProvider
	i64 u0x9c9e4c72b56ff0f4, ; 795 => crc645d80431ce5f73f11/ReorderableItemsViewAdapter_2
	i64 u0x9cb6a0e63a122ff1, ; 796 => android/content/pm/ShortcutInfo
	i64 u0x9cfab72a71a77b1e, ; 797 => androidx/navigation/Navigator$Extras
	i64 u0x9cfb8dda71b9bbdb, ; 798 => mono/android/view/ViewGroup_OnHierarchyChangeListenerImplementor
	i64 u0x9d1f43b333e65305, ; 799 => android/text/Spannable
	i64 u0x9d5ba0f725aa462c, ; 800 => com/google/android/material/appbar/AppBarLayout$Behavior
	i64 u0x9db6accc46c9ce7f, ; 801 => java/util/function/Predicate
	i64 u0x9dbfa302c7baf9ec, ; 802 => android/text/GetChars
	i64 u0x9ddb6fe7564e2094, ; 803 => kotlin/reflect/KDeclarationContainer
	i64 u0x9de83fd8b85d70fc, ; 804 => android/widget/SectionIndexer
	i64 u0x9e10a0b3efa170dc, ; 805 => android/view/ContextThemeWrapper
	i64 u0x9e26f9c944b82e69, ; 806 => crc64338477404e88479c/GenericGlobalLayoutListener
	i64 u0x9e6dc3e8eedaf8a8, ; 807 => java/net/SocketException
	i64 u0x9e8497fc52a96d4d, ; 808 => android/graphics/PorterDuff
	i64 u0x9e91524221d7f1f3, ; 809 => com/microsoft/maui/PlatformMauiAppCompatActivity
	i64 u0x9ecc38fa7e43a0c8, ; 810 => androidx/fragment/app/FragmentContainer
	i64 u0x9f320c2c164ae334, ; 811 => java/io/FileNotFoundException
	i64 u0x9f4c9bf8c1f6ddb2, ; 812 => androidx/core/view/ViewPropertyAnimatorCompat
	i64 u0x9f5a6b54beec1a29, ; 813 => mono/android/view/View_OnScrollChangeListenerImplementor
	i64 u0x9f65fac3f52997f1, ; 814 => crc6405d3442bc172c5a3/NaluShellItemRendererNavigationLayout
	i64 u0x9f950635a5c6617e, ; 815 => crc6452ffdc5b34af3a0f/MauiAppCompatEditText
	i64 u0x9fa1370a1b1093fa, ; 816 => java/lang/NullPointerException
	i64 u0x9fceb9720ff4752f, ; 817 => androidx/lifecycle/ViewModelStore
	i64 u0x9fd38b1b52fea46b, ; 818 => crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollStateListener
	i64 u0xa07cbd8408019386, ; 819 => java/net/Proxy
	i64 u0xa0cf83102ab6249f, ; 820 => crc640ec207abc449b2ca/ShellSearchViewAdapter_ObjectWrapper
	i64 u0xa0e8bade9ecc1b90, ; 821 => androidx/fragment/app/FragmentManager$OnBackStackChangedListener
	i64 u0xa0ef9facbe641466, ; 822 => androidx/core/view/ViewCompat
	i64 u0xa1ead478a027c56c, ; 823 => android/animation/ValueAnimator
	i64 u0xa1f5df9f29ce40b8, ; 824 => androidx/navigation/Navigator
	i64 u0xa1f69eeebebd7ca5, ; 825 => android/widget/ProgressBar
	i64 u0xa24d07cd0d5c4f0f, ; 826 => android/animation/TimeInterpolator
	i64 u0xa24ee676f2aaec87, ; 827 => androidx/appcompat/widget/SearchView
	i64 u0xa2c344771af945fc, ; 828 => androidx/activity/FullyDrawnReporter
	i64 u0xa2e4e9c6cc68ab48, ; 829 => com/google/android/material/datepicker/OnSelectionChangedListener
	i64 u0xa34b4db9fa4732cc, ; 830 => android/graphics/drawable/InsetDrawable
	i64 u0xa3859b5ed9f780d4, ; 831 => androidx/appcompat/widget/LinearLayoutCompat
	i64 u0xa398e93d7065b828, ; 832 => kotlin/Function
	i64 u0xa3ad720d45785742, ; 833 => androidx/appcompat/view/menu/MenuView
	i64 u0xa3ce560621e954d3, ; 834 => crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer
	i64 u0xa3d005b2db469996, ; 835 => android/widget/RadioButton
	i64 u0xa3d3c9e462460eb7, ; 836 => android/graphics/Paint$Style
	i64 u0xa4414bb71bf7bc36, ; 837 => androidx/lifecycle/ViewModelProvider$Factory
	i64 u0xa47433d85b440c29, ; 838 => androidx/core/util/Predicate
	i64 u0xa4cc8b3097166227, ; 839 => android/view/View$OnAttachStateChangeListener
	i64 u0xa4e745bf1607e5a9, ; 840 => android/opengl/Matrix
	i64 u0xa5080403dafe22a0, ; 841 => androidx/swiperefreshlayout/widget/SwipeRefreshLayout
	i64 u0xa5475b5d3e2dd34e, ; 842 => androidx/appcompat/widget/AppCompatAutoCompleteTextView
	i64 u0xa588668feb1b05b9, ; 843 => android/view/SurfaceView
	i64 u0xa59db4b8b7dbe046, ; 844 => javax/net/ssl/SSLSession
	i64 u0xa66e0e0698158040, ; 845 => androidx/appcompat/app/AlertDialog$Builder
	i64 u0xa6794d1f84bf041d, ; 846 => crc64e1fb321c08285b90/TableViewRenderer
	i64 u0xa6b282a2477038a5, ; 847 => androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener
	i64 u0xa6c9d2b7e3bddd51, ; 848 => org/xml/sax/SAXParseException
	i64 u0xa71a05f9293a6dbb, ; 849 => org/xml/sax/ContentHandler
	i64 u0xa71aafbfe7017e70, ; 850 => com/google/android/material/shape/MaterialShapeDrawable
	i64 u0xa7233c1d5f1fea9b, ; 851 => javax/microedition/khronos/opengles/GL10
	i64 u0xa757f83a95bc65d9, ; 852 => kotlin/reflect/KVariance
	i64 u0xa76f26c70ed71676, ; 853 => androidx/appcompat/app/ActionBar$TabListener
	i64 u0xa7fa861f4f28ceae, ; 854 => crc645d80431ce5f73f11/CarouselViewOnScrollListener
	i64 u0xa824ab889bcafcd2, ; 855 => androidx/recyclerview/widget/RecyclerView$LayoutParams
	i64 u0xa865adbdd81d9951, ; 856 => java/io/OutputStream
	i64 u0xa86f66387eaee170, ; 857 => android/content/SharedPreferences
	i64 u0xa87b56b08c12f7a3, ; 858 => crc64a096dc44ad241142/PlatformTicker_DurationScaleListener
	i64 u0xa8c8380ae261807d, ; 859 => android/widget/TextView$BufferType
	i64 u0xa8cc1540f74ab177, ; 860 => crc640a8d9a12ddbf2cf2/BatteryBroadcastReceiver
	i64 u0xa8d6159bcb046bd9, ; 861 => crc640ec207abc449b2ca/ScrollLayoutManager
	i64 u0xa94960ea73ff5ea8, ; 862 => androidx/navigation/NavGraphNavigator
	i64 u0xa95eae500754348a, ; 863 => java/net/SocketAddress
	i64 u0xa9ac09fff726bffd, ; 864 => android/graphics/Paint$Join
	i64 u0xa9acdba0129a6b21, ; 865 => crc645d80431ce5f73f11/GroupableItemsViewAdapter_2
	i64 u0xa9ce15e4e3a206da, ; 866 => android/text/TextWatcher
	i64 u0xaa1e83a09f2fc981, ; 867 => java/nio/Buffer
	i64 u0xaa3cafa21a3bea0f, ; 868 => androidx/viewpager/widget/ViewPager
	i64 u0xaa469f39e9e03bd4, ; 869 => androidx/lifecycle/ViewModelProvider$Factory$Companion
	i64 u0xaa46d09246372443, ; 870 => crc6452ffdc5b34af3a0f/ContentViewGroup
	i64 u0xaa75ead031784774, ; 871 => javax/net/ssl/SSLSocketFactory
	i64 u0xaa8e001a129a7284, ; 872 => com/google/android/material/navigation/NavigationBarPresenter
	i64 u0xaab2fc28da02a6c1, ; 873 => androidx/constraintlayout/widget/ConstraintAttribute$AttributeType
	i64 u0xaacdc63773b92c2d, ; 874 => androidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams
	i64 u0xaaf80014c7755e39, ; 875 => android/graphics/RecordingCanvas
	i64 u0xab2eb899e74adc32, ; 876 => androidx/recyclerview/widget/RecyclerView$RecyclerListener
	i64 u0xab8c989ed882efaa, ; 877 => androidx/constraintlayout/widget/Constraints
	i64 u0xabaefbbe8f188ae7, ; 878 => crc64eaf685e082aef0e5/SKGLViewHandler_MauiSKGLTextureView
	i64 u0xabc3cd0f40f748aa, ; 879 => java/lang/String
	i64 u0xabe6d6ebc681adc2, ; 880 => android/runtime/XmlReaderPullParser
	i64 u0xac047f65cff07e9e, ; 881 => android/graphics/PorterDuffXfermode
	i64 u0xac7bbd754d805e27, ; 882 => android/graphics/BitmapFactory
	i64 u0xac7c7e1bdd46f12a, ; 883 => androidx/recyclerview/widget/RecyclerView$ItemAnimator
	i64 u0xac86da7d9cd4863e, ; 884 => androidx/appcompat/app/ActionBar
	i64 u0xac9902bb0e4c5217, ; 885 => java/lang/IllegalArgumentException
	i64 u0xacaf4fe23af1f72a, ; 886 => [S
	i64 u0xacbf549cdef93bef, ; 887 => java/net/HttpURLConnection
	i64 u0xad41d5d6ae7c7e6d, ; 888 => androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measure
	i64 u0xad8d10280dfccd71, ; 889 => crc6452ffdc5b34af3a0f/ViewFragment
	i64 u0xad98cb000e5577d9, ; 890 => com/google/android/material/progressindicator/BaseProgressIndicator
	i64 u0xada2dd290ae3b2a4, ; 891 => crc6452ffdc5b34af3a0f/ClearButtonClickListener
	i64 u0xada6872f699d2ae8, ; 892 => [J
	i64 u0xadb29d4c73f24a8c, ; 893 => com/google/android/material/button/MaterialButton$OnCheckedChangeListener
	i64 u0xadf4980010c6c9e1, ; 894 => crc64fcf28c0e24b4cc31/MaterialDatePickerDismissListener
	i64 u0xae8c8ca30483ee35, ; 895 => androidx/navigation/NavBackStackEntry
	i64 u0xaf159c0e995e4702, ; 896 => com/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState
	i64 u0xaf1679a039f6fbb9, ; 897 => androidx/appcompat/widget/Toolbar
	i64 u0xaf21fa4d321c1cba, ; 898 => androidx/core/text/PrecomputedTextCompat$Params
	i64 u0xafdf04e9229184a3, ; 899 => com/google/android/material/shape/ShapeAppearanceModel$Builder
	i64 u0xb00eab597b120f1c, ; 900 => android/view/KeyboardShortcutGroup
	i64 u0xb02badeb1c97535c, ; 901 => java/lang/Integer
	i64 u0xb0888408f321b943, ; 902 => androidx/appcompat/app/AppCompatDialog
	i64 u0xb0ce67e93b2385ca, ; 903 => androidx/constraintlayout/widget/ConstraintSet$Constraint
	i64 u0xb1878b1eb093bf36, ; 904 => androidx/navigation/internal/NavContext
	i64 u0xb18d71343ca8e96f, ; 905 => java/lang/Exception
	i64 u0xb209d55b71ead22c, ; 906 => android/view/animation/Interpolator
	i64 u0xb254043df975968d, ; 907 => mono/androidx/core/view/ActionProvider_SubUiVisibilityListenerImplementor
	i64 u0xb2804673d66dd12c, ; 908 => androidx/constraintlayout/core/motion/key/MotionKey
	i64 u0xb2a2c4218a8e7d1d, ; 909 => kotlin/sequences/Sequence
	i64 u0xb2b2e615ea3f507a, ; 910 => crc6452ffdc5b34af3a0f/PlatformTouchGraphicsView
	i64 u0xb2bfba2c56d4b5dc, ; 911 => androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties
	i64 u0xb30a9983aabe769e, ; 912 => microsoft/maui/essentials/fileProvider
	i64 u0xb329f158c70397be, ; 913 => androidx/navigation/NavigatorState
	i64 u0xb3369008f4fe1419, ; 914 => androidx/appcompat/app/AppCompatActivity
	i64 u0xb3693705985e8b13, ; 915 => androidx/core/view/accessibility/AccessibilityViewCommand
	i64 u0xb374dc7d92c34054, ; 916 => android/webkit/WebViewClient
	i64 u0xb377ef937a0bfe7d, ; 917 => androidx/navigation/NavController
	i64 u0xb378438cc777bbf0, ; 918 => android/view/WindowManager$LayoutParams
	i64 u0xb3d4cbc19434ef12, ; 919 => android/util/SizeF
	i64 u0xb3ea8750328eba6b, ; 920 => android/graphics/RectF
	i64 u0xb3f543d691f25c2c, ; 921 => android/content/DialogInterface$OnShowListener
	i64 u0xb42026236b8f4f29, ; 922 => androidx/drawerlayout/widget/DrawerLayout
	i64 u0xb43bff1eb757d5fb, ; 923 => org/xmlpull/v1/XmlPullParser
	i64 u0xb449ae5af4bca8d8, ; 924 => androidx/browser/customtabs/EngagementSignalsCallback
	i64 u0xb44c711ce591a772, ; 925 => mono/android/view/View_OnTouchListenerImplementor
	i64 u0xb4792773637390c2, ; 926 => com/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener
	i64 u0xb4f47430f94297c1, ; 927 => crc6452ffdc5b34af3a0f/MauiPageControl
	i64 u0xb4fc3e21cc054bc7, ; 928 => android/graphics/Paint
	i64 u0xb53d622553a3f20d, ; 929 => crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_ShellFlyoutWindowInsetListener
	i64 u0xb54eff3a21a3eefa, ; 930 => androidx/loader/app/LoaderManager$LoaderCallbacks
	i64 u0xb55ac5b60ac90870, ; 931 => java/nio/IntBuffer
	i64 u0xb56e3efa284790aa, ; 932 => android/view/WindowInsets
	i64 u0xb56e879bb5d599f3, ; 933 => android/window/OnBackInvokedCallback
	i64 u0xb570f3bf7dea9b6e, ; 934 => mono/androidx/drawerlayout/widget/DrawerLayout_DrawerListenerImplementor
	i64 u0xb58270d6ced2349e, ; 935 => androidx/constraintlayout/core/widgets/HelperWidget
	i64 u0xb5ac04c19de8aabf, ; 936 => android/widget/AbsListView
	i64 u0xb5cc78a6da81db86, ; 937 => androidx/core/view/ScaleGestureDetectorCompat
	i64 u0xb609cd2eea685fb3, ; 938 => androidx/navigation/ui/AppBarConfiguration$Builder
	i64 u0xb6425fca959ab57e, ; 939 => android/text/TextUtils$TruncateAt
	i64 u0xb6880deb4171acbc, ; 940 => com/google/android/material/shape/EdgeTreatment
	i64 u0xb69237f2a9d74c94, ; 941 => mono/android/view/View_OnKeyListenerImplementor
	i64 u0xb69317d4cbae2478, ; 942 => android/content/res/Configuration
	i64 u0xb6b11675684b5f05, ; 943 => crc6488302ad6e9e4df1a/ImageLoaderCallbackBase_1
	i64 u0xb6c4749da9477c3a, ; 944 => [B
	i64 u0xb6ea91db24be70cd, ; 945 => com/microsoft/maui/PlatformWrapperView
	i64 u0xb76b9ac76caa5270, ; 946 => crc64e1fb321c08285b90/FrameRenderer
	i64 u0xb773bd566b4f471e, ; 947 => crc64338477404e88479c/GenericAnimatorListener
	i64 u0xb77aae9e2e13bfcc, ; 948 => android/app/Service
	i64 u0xb79687aac992f83a, ; 949 => androidx/viewpager2/adapter/FragmentViewHolder
	i64 u0xb7f60ace3fa0816b, ; 950 => android/view/Window
	i64 u0xb7fc24ca8fecd2c5, ; 951 => mono/android/view/View_OnAttachStateChangeListenerImplementor
	i64 u0xb8782f587a705319, ; 952 => com/microsoft/maui/PlatformViewGroup
	i64 u0xb8df224d6b778ca3, ; 953 => android/view/View
	i64 u0xb8f2521e5d90246f, ; 954 => crc64338477404e88479c/ToolbarExtensions_ToolbarTitleIconImageView
	i64 u0xb912b645a91e2c03, ; 955 => androidx/constraintlayout/widget/SharedValues$SharedValuesListener
	i64 u0xb952c578f3377537, ; 956 => crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog_CallBack
	i64 u0xb97377cead771d2e, ; 957 => com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener
	i64 u0xb98d5fbcb0b69f1e, ; 958 => androidx/constraintlayout/core/widgets/Helper
	i64 u0xb9cdbe6eddac55c0, ; 959 => mono/com/google/android/material/navigation/NavigationView_OnNavigationItemSelectedListenerImplementor
	i64 u0xb9e48b25660487c5, ; 960 => javax/net/ssl/TrustManager
	i64 u0xba263234cbab6d9a, ; 961 => androidx/navigation/NavDestination$DeepLinkMatch
	i64 u0xbab1d898335578c3, ; 962 => androidx/constraintlayout/motion/widget/MotionScene
	i64 u0xbacf55cfc50d3d0b, ; 963 => kotlin/reflect/KParameter$Kind
	i64 u0xbb3ebf1104278120, ; 964 => androidx/constraintlayout/core/ArrayRow
	i64 u0xbb41c32523812652, ; 965 => android/widget/Button
	i64 u0xbb4c11ba65820e00, ; 966 => androidx/constraintlayout/motion/utils/ViewState
	i64 u0xbb84ccbe48f6c18b, ; 967 => android/os/Looper
	i64 u0xbbaf4b15fe6e0964, ; 968 => android/text/SpannableString
	i64 u0xbc201330f4acc6fb, ; 969 => android/widget/TimePicker
	i64 u0xbc23f0c88f3b93bb, ; 970 => android/webkit/WebResourceError
	i64 u0xbc7639d7badc3890, ; 971 => androidx/recyclerview/widget/ItemTouchHelper$Callback
	i64 u0xbc7d00ca5216ea6a, ; 972 => crc64ba438d8f48cf7e75/IntermediateActivity
	i64 u0xbc89a6074f33c9ca, ; 973 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat
	i64 u0xbcd08d64a6ace96f, ; 974 => androidx/constraintlayout/core/Metrics
	i64 u0xbd8eeb1678aa451f, ; 975 => androidx/core/app/TaskStackBuilder
	i64 u0xbdda3de944afbbe2, ; 976 => androidx/navigation/NavHostController
	i64 u0xbf2634fa5f7ca77a, ; 977 => mono/android/widget/TextView_OnEditorActionListenerImplementor
	i64 u0xbf6d427143271cb3, ; 978 => java/lang/Object
	i64 u0xbf9dae2beff68075, ; 979 => android/graphics/Insets
	i64 u0xbfcccc29cac8e8a1, ; 980 => mono/androidx/activity/contextaware/OnContextAvailableListenerImplementor
	i64 u0xbfd75d4068a859a0, ; 981 => androidx/constraintlayout/motion/widget/Key
	i64 u0xbfee75e113b64f18, ; 982 => android/widget/SpinnerAdapter
	i64 u0xc00f4c2f11efdcff, ; 983 => java/lang/ClassNotFoundException
	i64 u0xc012d4a9d397728a, ; 984 => com/google/android/material/shape/ShapeAppearanceModel
	i64 u0xc095e5da02b35ab7, ; 985 => androidx/core/view/accessibility/AccessibilityWindowInfoCompat
	i64 u0xc0d2632c9e89e62f, ; 986 => crc64e1fb321c08285b90/ListViewRenderer_Container
	i64 u0xc0f8739dda93c69d, ; 987 => androidx/navigation/NavAction
	i64 u0xc11dfa8dfc0140f2, ; 988 => com/google/android/material/datepicker/MaterialDatePicker$Builder
	i64 u0xc194cf35700f24d1, ; 989 => android/view/animation/AnimationSet
	i64 u0xc1a43ce814bd6203, ; 990 => android/content/ClipData$Item
	i64 u0xc1a807325c15cf73, ; 991 => android/graphics/Bitmap
	i64 u0xc20adf5695552b4f, ; 992 => androidx/constraintlayout/core/motion/CustomAttribute$AttributeType
	i64 u0xc2512364d51a7359, ; 993 => android/widget/SeekBar
	i64 u0xc2699473eca9d329, ; 994 => com/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer
	i64 u0xc288a8550f7ef636, ; 995 => android/view/SubMenu
	i64 u0xc2a8e50a5f08afc6, ; 996 => mono/java/lang/RunnableImplementor
	i64 u0xc2d2916e08f7fcd5, ; 997 => android/view/WindowInsetsAnimationController
	i64 u0xc3448e73cf4fda29, ; 998 => com/google/android/material/bottomnavigation/BottomNavigationItemView
	i64 u0xc3710a3e4c99d946, ; 999 => androidx/constraintlayout/motion/widget/OnSwipe
	i64 u0xc37abcf03ffed696, ; 1000 => androidx/constraintlayout/core/LinearSystem
	i64 u0xc3a0d1e70fc04a12, ; 1001 => androidx/fragment/app/strictmode/Violation
	i64 u0xc3c63b51bbca4c69, ; 1002 => crc6452ffdc5b34af3a0f/MaterialActivityIndicator
	i64 u0xc3eb0cbb47f178b9, ; 1003 => java/lang/Enum
	i64 u0xc410281d3f079bb9, ; 1004 => kotlin/reflect/KClassifier
	i64 u0xc430119c0a46ebac, ; 1005 => androidx/browser/customtabs/CustomTabsSession$PendingSession
	i64 u0xc452ee0901c19a4d, ; 1006 => android/graphics/drawable/LayerDrawable
	i64 u0xc4667e0e3dcb2142, ; 1007 => crc6452ffdc5b34af3a0f/MauiPicker
	i64 u0xc4998152ef9eb5a5, ; 1008 => kotlin/reflect/KParameter
	i64 u0xc4e1d7e4d6990b04, ; 1009 => android/database/Cursor
	i64 u0xc509661f018da630, ; 1010 => androidx/appcompat/widget/AppCompatCheckBox
	i64 u0xc51b80477c82e506, ; 1011 => androidx/constraintlayout/core/motion/key/MotionKeyPosition
	i64 u0xc5369e1c8e0778b2, ; 1012 => com/google/android/material/appbar/AppBarLayout$LayoutParams
	i64 u0xc5b5e4b920f555ee, ; 1013 => com/microsoft/maui/PlatformDispatcher
	i64 u0xc606e1058d794da9, ; 1014 => java/lang/AutoCloseable
	i64 u0xc60c9333403c3d74, ; 1015 => crc643f2b18b2570eaa5a/PlatformGraphicsView
	i64 u0xc63933355b4d467d, ; 1016 => android/widget/CompoundButton
	i64 u0xc63d7737310ec2d2, ; 1017 => androidx/appcompat/content/res/AppCompatResources
	i64 u0xc63d8ed5f16cff9f, ; 1018 => android/widget/DatePicker
	i64 u0xc66b28b06af00e09, ; 1019 => crc640ec207abc449b2ca/ShellItemRendererBase
	i64 u0xc68a0ac78e093ec5, ; 1020 => crc64fcf28c0e24b4cc31/SearchBarHandler_FocusChangeListener
	i64 u0xc6a64908f989db1f, ; 1021 => java/util/Spliterator
	i64 u0xc6dcfddd28ee4b89, ; 1022 => mono/android/widget/AdapterView_OnItemClickListenerImplementor
	i64 u0xc721b83c1b0725c6, ; 1023 => crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer
	i64 u0xc7352532882255e4, ; 1024 => androidx/activity/result/contract/ActivityResultContract
	i64 u0xc7e7d72888a9cbd1, ; 1025 => android/view/accessibility/AccessibilityWindowInfo
	i64 u0xc83910308b360de2, ; 1026 => androidx/appcompat/widget/SwitchCompat
	i64 u0xc83bcc1744de4118, ; 1027 => crc640ec207abc449b2ca/ShellToolbarTracker
	i64 u0xc83f7693ddf5a6cb, ; 1028 => crc640ec207abc449b2ca/ShellSectionRenderer_ViewPagerPageChanged
	i64 u0xc8c11b250ce4b41e, ; 1029 => android/view/ScaleGestureDetector$SimpleOnScaleGestureListener
	i64 u0xc8d5c33e136ee12d, ; 1030 => androidx/appcompat/widget/AppCompatImageButton
	i64 u0xc8dabb1ec9568e80, ; 1031 => com/google/android/material/bottomsheet/BottomSheetBehavior
	i64 u0xc9555246542a99da, ; 1032 => android/os/Binder
	i64 u0xc9907bd32c160fff, ; 1033 => android/util/Log
	i64 u0xc9f0b2a1b7594f51, ; 1034 => java/util/concurrent/Future$State
	i64 u0xca35caf567cfa745, ; 1035 => java/util/Collection
	i64 u0xca6532e26e36e7d3, ; 1036 => crc64396a3fe5f8138e3f/KeepAliveService
	i64 u0xcabf871ef950ad91, ; 1037 => android/view/View$OnClickListener
	i64 u0xcac9125ba385a3b7, ; 1038 => mono/androidx/constraintlayout/motion/widget/MotionLayout_TransitionListenerImplementor
	i64 u0xcb4af9b128fa333f, ; 1039 => android/view/SurfaceHolder
	i64 u0xcb502115d02cfb31, ; 1040 => androidx/activity/OnBackPressedCallback
	i64 u0xcb6ab3cbe5fe668b, ; 1041 => crc648e35430423bd4943/SKSurfaceView
	i64 u0xcb8d1d6001681e7e, ; 1042 => crc645d80431ce5f73f11/TemplatedItemViewHolder
	i64 u0xcbbe7354a1b9c7e3, ; 1043 => androidx/fragment/app/DialogFragment
	i64 u0xcbc34fae61c9b002, ; 1044 => androidx/recyclerview/widget/RecyclerView$ViewHolder
	i64 u0xcc306823503920e9, ; 1045 => android/app/Application
	i64 u0xcc3c26b070861b6e, ; 1046 => android/view/ViewPropertyAnimator
	i64 u0xcc94b924b6f55b54, ; 1047 => android/content/pm/ShortcutManager
	i64 u0xcdadbcef63abc790, ; 1048 => androidx/constraintlayout/core/state/WidgetFrame
	i64 u0xcde00401583f8516, ; 1049 => androidx/constraintlayout/core/widgets/analyzer/BasicMeasure
	i64 u0xcdefa3530f990c69, ; 1050 => androidx/recyclerview/widget/ItemTouchUIUtil
	i64 u0xcdf4fe3b1db1eeb0, ; 1051 => android/view/MenuItem
	i64 u0xce3b78826c33a15b, ; 1052 => android/view/View$MeasureSpec
	i64 u0xce4b3c9d4e20935c, ; 1053 => androidx/navigation/ui/AppBarConfiguration
	i64 u0xce776181c20a0848, ; 1054 => com/google/android/material/datepicker/CalendarConstraints
	i64 u0xce8f455b2f4af3f3, ; 1055 => crc6452ffdc5b34af3a0f/MauiWebChromeClient
	i64 u0xcee19936e5b7407d, ; 1056 => android/graphics/Xfermode
	i64 u0xcefb45e7022310ea, ; 1057 => com/microsoft/maui/HybridJavaScriptInterface
	i64 u0xcf4a3917e4797c13, ; 1058 => androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener
	i64 u0xcf5118f37190e6ff, ; 1059 => androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks
	i64 u0xcf5d2853c928e058, ; 1060 => org/xml/sax/InputSource
	i64 u0xcf8c0a6e6039af65, ; 1061 => com/google/android/material/materialswitch/MaterialSwitch
	i64 u0xcfb9636813513757, ; 1062 => mono/androidx/appcompat/widget/SearchView_OnQueryTextListenerImplementor
	i64 u0xd0733c320aa3ff03, ; 1063 => mono/android/view/View_OnLayoutChangeListenerImplementor
	i64 u0xd0e722c3b0bde16f, ; 1064 => android/graphics/Typeface
	i64 u0xd0fdb8dd4573f5f7, ; 1065 => android/window/BackEvent
	i64 u0xd1b288a9c7bb8f53, ; 1066 => java/lang/Double
	i64 u0xd1bb565fc45586eb, ; 1067 => android/app/PendingIntent
	i64 u0xd1c6f898302a054f, ; 1068 => crc640ec207abc449b2ca/ShellSearchViewAdapter_CustomFilter
	i64 u0xd1c7138d80f67b9f, ; 1069 => crc648e35430423bd4943/GLTextureView_LogWriter
	i64 u0xd1d2fd97be491c90, ; 1070 => androidx/constraintlayout/core/widgets/analyzer/DependencyNode
	i64 u0xd202c8ea2a504e12, ; 1071 => android/webkit/WebSettings
	i64 u0xd22f5c0c8def47ff, ; 1072 => android/preference/PreferenceManager
	i64 u0xd23c2ba7064dd9dd, ; 1073 => mono/android/app/DatePickerDialog_OnDateSetListenerImplementor
	i64 u0xd26195c132985edf, ; 1074 => crc6452ffdc5b34af3a0f/MauiHorizontalScrollView
	i64 u0xd2699e3ebace7071, ; 1075 => crc64d03425a244440d8e/VirtualScrollRecyclerViewLinearSmoothScroller
	i64 u0xd294b4da088b36d0, ; 1076 => androidx/core/util/Consumer
	i64 u0xd2fc750314fd2213, ; 1077 => [D
	i64 u0xd3216151c34fd6f8, ; 1078 => androidx/navigation/ui/NavigationUI
	i64 u0xd37bd51464b51f79, ; 1079 => android/graphics/drawable/RippleDrawable
	i64 u0xd39c770b67de9183, ; 1080 => android/app/AlertDialog
	i64 u0xd3c43ee198e77de2, ; 1081 => androidx/appcompat/view/menu/MenuBuilder
	i64 u0xd3d6af387071053c, ; 1082 => androidx/constraintlayout/core/widgets/analyzer/WidgetRun
	i64 u0xd4e8bcbe7fd00d99, ; 1083 => androidx/constraintlayout/core/widgets/analyzer/Dependency
	i64 u0xd515a0014141847e, ; 1084 => androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measurer
	i64 u0xd58cf9ab9369731e, ; 1085 => com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener
	i64 u0xd59ecec99fd063b4, ; 1086 => androidx/navigation/NavOptions
	i64 u0xd5a28b8fa6d48e71, ; 1087 => android/os/Build
	i64 u0xd5bfeae2074a5b36, ; 1088 => android/widget/Filter$FilterResults
	i64 u0xd6880b1e41bf57b5, ; 1089 => java/io/Reader
	i64 u0xd6ec414c6f0409db, ; 1090 => androidx/drawerlayout/widget/DrawerLayout$LayoutParams
	i64 u0xd6fbbcea0d52a2ad, ; 1091 => org/xml/sax/Locator
	i64 u0xd72e462ea82cbb86, ; 1092 => crc64338477404e88479c/ToolbarExtensions_AccessibilityDelegateCompatImpl
	i64 u0xd73eadb606b3f155, ; 1093 => androidx/navigation/NavigatorProvider
	i64 u0xd758f43330d4e0ad, ; 1094 => android/graphics/drawable/Icon
	i64 u0xd780b8c009a97eae, ; 1095 => androidx/constraintlayout/widget/ConstraintSet$Motion
	i64 u0xd7811591c5567074, ; 1096 => javax/microedition/khronos/opengles/GL
	i64 u0xd789480e36c925ff, ; 1097 => com/microsoft/maui/PlatformDrawable
	i64 u0xd7bf0ca2c70de05c, ; 1098 => android/util/DisplayMetrics
	i64 u0xd7d412ecfd847e8d, ; 1099 => android/view/WindowInsetsAnimation
	i64 u0xd7e1e4845540748c, ; 1100 => crc640ec207abc449b2ca/ShellSearchView_ClipDrawableWrapper
	i64 u0xd7f6c403483ad98d, ; 1101 => kotlinx/serialization/encoding/CompositeEncoder
	i64 u0xd81cde178598fd86, ; 1102 => com/google/android/material/progressindicator/CircularProgressIndicator
	i64 u0xd88443e11b25ea33, ; 1103 => java/util/function/UnaryOperator
	i64 u0xd8aaec9071b6abf2, ; 1104 => crc645d80431ce5f73f11/CarouselSpacingItemDecoration
	i64 u0xd8ab954c8665d775, ; 1105 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat$RangeInfoCompat
	i64 u0xd95d6dc3cf850ced, ; 1106 => android/view/View$AccessibilityDelegate
	i64 u0xd9894fafe0aa82b4, ; 1107 => mono/androidx/appcompat/widget/Toolbar_OnMenuItemClickListenerImplementor
	i64 u0xd9aebd86bdaf8ad1, ; 1108 => androidx/fragment/app/FragmentResultListener
	i64 u0xd9af3f71e595db52, ; 1109 => kotlin/reflect/KTypeParameter
	i64 u0xd9bf98f7765a21b1, ; 1110 => android/graphics/drawable/shapes/Shape
	i64 u0xd9e8dceb2dc6a1aa, ; 1111 => crc64d03425a244440d8e/VirtualScrollHandler_SwipeRefreshListener
	i64 u0xd9f80c7ded36b670, ; 1112 => crc64e1fb321c08285b90/ViewRenderer
	i64 u0xda24dc0f1c8c18bc, ; 1113 => crc640ec207abc449b2ca/ShellItemRenderer
	i64 u0xda68913bc1c106cd, ; 1114 => com/microsoft/maui/PlatformLineHeightSpan
	i64 u0xdad7ff1756c073f5, ; 1115 => androidx/constraintlayout/core/parser/CLObject
	i64 u0xdbb1cb3e761b7615, ; 1116 => crc645d80431ce5f73f11/PositionalSmoothScroller
	i64 u0xdbb76cb30e7b6509, ; 1117 => android/content/ContentResolver
	i64 u0xdc132bd7fe147400, ; 1118 => androidx/core/graphics/drawable/DrawableCompat
	i64 u0xdcbab16d05f31663, ; 1119 => android/app/SearchableInfo
	i64 u0xdce51d0c09d90fa8, ; 1120 => com/google/android/material/navigation/NavigationBarMenuView
	i64 u0xdd20fdef9c9ddad0, ; 1121 => com/microsoft/maui/MauiViewGroup
	i64 u0xdd3b9929bc462c67, ; 1122 => crc645d80431ce5f73f11/NongreedySnapHelper
	i64 u0xdd463626e67f1bf6, ; 1123 => androidx/loader/app/LoaderManager
	i64 u0xdd812f1d4afa427b, ; 1124 => java/lang/UnsupportedOperationException
	i64 u0xddbb492979f5c092, ; 1125 => com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener
	i64 u0xdde3ded0ec573476, ; 1126 => androidx/recyclerview/widget/RecyclerView$Recycler
	i64 u0xddeb5e38523313ea, ; 1127 => android/content/DialogInterface$OnKeyListener
	i64 u0xde36efb42da7cc2d, ; 1128 => javax/net/ssl/SSLSessionContext
	i64 u0xde661e8331fec958, ; 1129 => androidx/appcompat/graphics/drawable/DrawerArrowDrawable
	i64 u0xde77d411368f787e, ; 1130 => crc64338477404e88479c/InnerScaleListener
	i64 u0xdeca2ec5a22a5e73, ; 1131 => crc648e35430423bd4943/SKGLTextureView
	i64 u0xdedb15411393ac36, ; 1132 => crc64fcf28c0e24b4cc31/MaterialTimePickerPositiveButtonClickListener
	i64 u0xdf5054a9f97542a7, ; 1133 => androidx/constraintlayout/core/motion/utils/TypedValues
	i64 u0xdf57213be15322dd, ; 1134 => android/graphics/Paint$FontMetrics
	i64 u0xdf7a8cd0384eaf2c, ; 1135 => android/view/animation/DecelerateInterpolator
	i64 u0xdfabd9351f4351a6, ; 1136 => [Ljava/lang/Object;
	i64 u0xdfecd839d4f3e1a4, ; 1137 => androidx/appcompat/widget/AppCompatButton
	i64 u0xdfef58a3c722a78d, ; 1138 => android/view/ContextMenu
	i64 u0xe024b538ad65ea66, ; 1139 => java/util/function/Consumer
	i64 u0xe0446bf91fb0c2dd, ; 1140 => java/lang/NoClassDefFoundError
	i64 u0xe092996eb02be58a, ; 1141 => android/webkit/RenderProcessGoneDetail
	i64 u0xe0b2becf1de762d8, ; 1142 => kotlinx/serialization/DeserializationStrategy
	i64 u0xe0b600ed9de21982, ; 1143 => com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener
	i64 u0xe0f47e92347d97e9, ; 1144 => android/os/Parcelable
	i64 u0xe116bc26f4f89e46, ; 1145 => androidx/fragment/app/FragmentFactory
	i64 u0xe149f6bc65d447d8, ; 1146 => androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action
	i64 u0xe156c210e126089c, ; 1147 => android/view/ViewStructure
	i64 u0xe1b04ab6156538aa, ; 1148 => crc64e1fb321c08285b90/CellRenderer_RendererHolder
	i64 u0xe1b3c5871398eb28, ; 1149 => java/nio/channels/FileChannel
	i64 u0xe1bb787ca7ca5fee, ; 1150 => androidx/appcompat/app/AppCompatCallback
	i64 u0xe1bf08ed09c2c547, ; 1151 => android/widget/Filterable
	i64 u0xe1c4b0e3dc9d5397, ; 1152 => crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollHelper
	i64 u0xe1e9b8b006533b8c, ; 1153 => crc6452ffdc5b34af3a0f/WebViewExtensions_JavascriptResult
	i64 u0xe22bb95540a673ba, ; 1154 => android/window/OnBackInvokedDispatcher
	i64 u0xe28cd0a2e6de00c1, ; 1155 => java/security/KeyStore
	i64 u0xe2c52c671f9ce7bc, ; 1156 => androidx/constraintlayout/motion/widget/MotionLayout$MotionTracker
	i64 u0xe324013d7e39b88a, ; 1157 => mono/android/content/DialogInterface_OnCancelListenerImplementor
	i64 u0xe351dccbfffb7df1, ; 1158 => crc64338477404e88479c/FragmentContainer
	i64 u0xe37bab6623ca3f34, ; 1159 => androidx/lifecycle/ViewModel
	i64 u0xe3843bf91193455c, ; 1160 => android/util/SparseArray
	i64 u0xe38528954b158fff, ; 1161 => java/util/concurrent/Executor
	i64 u0xe39829b35e720e04, ; 1162 => java/util/function/IntConsumer
	i64 u0xe3b32b29aed12354, ; 1163 => mono/com/google/android/material/checkbox/MaterialCheckBox_OnErrorChangedListenerImplementor
	i64 u0xe437ac3d638a3fef, ; 1164 => android/text/method/BaseKeyListener
	i64 u0xe4c5b0a99cb44963, ; 1165 => kotlin/reflect/KTypeProjection$Companion
	i64 u0xe4e8702fce78eb3a, ; 1166 => crc640ec207abc449b2ca/ShellSearchViewAdapter
	i64 u0xe5028846deb1244d, ; 1167 => com/microsoft/maui/PlatformLogger
	i64 u0xe50fb4f0adb1330f, ; 1168 => android/widget/ImageView
	i64 u0xe5198b3185c5450a, ; 1169 => android/text/NoCopySpan
	i64 u0xe59c130e7d1e4ac3, ; 1170 => java/security/SecureRandom
	i64 u0xe5abbaa9de37d34b, ; 1171 => net/dot/jni/ManagedPeer
	i64 u0xe663c278c572f570, ; 1172 => android/database/CharArrayBuffer
	i64 u0xe66e73e6f14e03d2, ; 1173 => android/widget/AdapterView$OnItemLongClickListener
	i64 u0xe6b76c398e304c92, ; 1174 => kotlin/coroutines/Continuation
	i64 u0xe6cd200754f8f60a, ; 1175 => android/view/Window$Callback
	i64 u0xe6d0135d38ccb41c, ; 1176 => androidx/appcompat/widget/LinearLayoutCompat$LayoutParams
	i64 u0xe72468967b13cd11, ; 1177 => androidx/appcompat/view/ActionMode
	i64 u0xe7452a6f5c925f12, ; 1178 => androidx/viewpager/widget/ViewPager$OnPageChangeListener
	i64 u0xe79198d17cd61fdd, ; 1179 => android/content/pm/PackageInfo
	i64 u0xe79ac91277736a72, ; 1180 => androidx/cursoradapter/widget/CursorAdapter
	i64 u0xe7cd116bc6268309, ; 1181 => mono/com/google/android/material/tabs/TabLayout_BaseOnTabSelectedListenerImplementor
	i64 u0xe7f8d72d37eced45, ; 1182 => android/view/View$OnDragListener
	i64 u0xe81ccd56d897dfbf, ; 1183 => android/content/DialogInterface$OnMultiChoiceClickListener
	i64 u0xe86c900b9d4ca193, ; 1184 => com/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback
	i64 u0xe89da97b609fddcb, ; 1185 => kotlinx/coroutines/CoroutineScope
	i64 u0xe8ad0158c9625a37, ; 1186 => kotlinx/coroutines/flow/MutableSharedFlow
	i64 u0xe8b52a7318e34a5d, ; 1187 => androidx/core/view/WindowCompat
	i64 u0xe8c975a4b0a27974, ; 1188 => androidx/lifecycle/MutableLiveData
	i64 u0xe8cbe514aeeebda7, ; 1189 => com/google/android/material/navigation/NavigationBarItemView
	i64 u0xe8d0c30ab85673ff, ; 1190 => android/view/View$OnTouchListener
	i64 u0xe8f0eb470992de94, ; 1191 => androidx/constraintlayout/core/state/Transition
	i64 u0xe9386aaf92488cd7, ; 1192 => android/widget/EdgeEffect
	i64 u0xe94dd9d7a0bada9f, ; 1193 => android/content/res/AssetManager
	i64 u0xe94e56d31bbb02b6, ; 1194 => com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener
	i64 u0xe9a6a557012633af, ; 1195 => crc64338477404e88479c/DragAndDropGestureHandler
	i64 u0xe9bcaa3b5452aace, ; 1196 => mono/com/google/android/material/textfield/TextInputLayout_OnEditTextAttachedListenerImplementor
	i64 u0xe9f1e6df0de3646b, ; 1197 => androidx/cardview/widget/CardView
	i64 u0xea728e0f517c558e, ; 1198 => kotlin/reflect/KClass
	i64 u0xea77581d05ee4142, ; 1199 => android/view/ViewTreeObserver$OnGlobalLayoutListener
	i64 u0xeabd09c26b2ff655, ; 1200 => androidx/constraintlayout/core/state/Transition$WidgetState
	i64 u0xeaeb4c8036a90f29, ; 1201 => crc640a8d9a12ddbf2cf2/DeviceDisplayImplementation_Listener
	i64 u0xeb76f946edffae29, ; 1202 => androidx/constraintlayout/widget/ConstraintLayout$LayoutParams
	i64 u0xeb82145dcac4c559, ; 1203 => java/lang/Long
	i64 u0xeb918642e3f3d0ee, ; 1204 => com/google/android/material/appbar/MaterialToolbar
	i64 u0xebde6ceeaa9330d7, ; 1205 => androidx/constraintlayout/core/widgets/ConstraintAnchor
	i64 u0xebe39d8298b84309, ; 1206 => androidx/lifecycle/Lifecycle$State
	i64 u0xec423b5666e4a47b, ; 1207 => androidx/appcompat/app/AlertDialog_IDialogInterfaceOnMultiChoiceClickListenerImplementor
	i64 u0xec8b276c12c354ff, ; 1208 => android/widget/HorizontalScrollView
	i64 u0xec949171e33dfda8, ; 1209 => kotlinx/serialization/encoding/Decoder
	i64 u0xeca1a1cbdf01eb65, ; 1210 => androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback
	i64 u0xecf577a3b59693fa, ; 1211 => androidx/fragment/app/FragmentActivity
	i64 u0xed22ca5fb9936a1e, ; 1212 => androidx/constraintlayout/core/parser/CLArray
	i64 u0xed3bf28f37177c87, ; 1213 => android/content/SharedPreferences$OnSharedPreferenceChangeListener
	i64 u0xed49ed70aa9be1b3, ; 1214 => java/nio/channels/spi/AbstractInterruptibleChannel
	i64 u0xed6599ed03a4d5c7, ; 1215 => androidx/constraintlayout/core/motion/CustomVariable
	i64 u0xee58348f4c4ad939, ; 1216 => javax/net/ssl/HostnameVerifier
	i64 u0xee6f3d1e7507d907, ; 1217 => java/util/Enumeration
	i64 u0xeeb466b1609c8ddb, ; 1218 => androidx/viewpager/widget/ViewPager$OnAdapterChangeListener
	i64 u0xeec4bbde96108858, ; 1219 => com/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator
	i64 u0xeed6692b305e945a, ; 1220 => crc64e1fb321c08285b90/SwitchCellView
	i64 u0xeed97b1a03611806, ; 1221 => javax/microedition/khronos/egl/EGLContext
	i64 u0xeef328d1f5b0ffd5, ; 1222 => crc645d80431ce5f73f11/SelectableViewHolder
	i64 u0xef2f2996a1d369cc, ; 1223 => java/io/FileInputStream
	i64 u0xef6203b6045c149b, ; 1224 => androidx/constraintlayout/widget/ConstraintSet$Transform
	i64 u0xef7212ef395f64aa, ; 1225 => mono/android/view/View_OnFocusChangeListenerImplementor
	i64 u0xef7b5b1ae365a0df, ; 1226 => androidx/navigation/fragment/NavHostFragment
	i64 u0xef953c41325a3428, ; 1227 => java/io/PrintWriter
	i64 u0xefab55f6bd8b6a2c, ; 1228 => androidx/constraintlayout/core/motion/utils/FloatRect
	i64 u0xefd8c7aa4b48418e, ; 1229 => android/widget/LinearLayout
	i64 u0xefe20f47f9dcda2e, ; 1230 => com/microsoft/maui/ImageLoaderCallback
	i64 u0xf025927f8e99b866, ; 1231 => androidx/recyclerview/widget/RecyclerView$OnFlingListener
	i64 u0xf0654f9be531078e, ; 1232 => java/io/Closeable
	i64 u0xf06b3faff90d301b, ; 1233 => androidx/appcompat/widget/Toolbar$LayoutParams
	i64 u0xf0b145cb4b481b64, ; 1234 => mono/com/google/android/material/appbar/AppBarLayout_OnOffsetChangedListenerImplementor
	i64 u0xf0cf138d551e7388, ; 1235 => crc645d80431ce5f73f11/SizedItemContentView
	i64 u0xf11f22a6441fcfbc, ; 1236 => java/lang/IndexOutOfBoundsException
	i64 u0xf1244788d28ae1f7, ; 1237 => androidx/lifecycle/AtomicReference
	i64 u0xf14ce56a33f46035, ; 1238 => android/graphics/RenderEffect
	i64 u0xf16e73c8be28bf16, ; 1239 => java/lang/annotation/Annotation
	i64 u0xf174c28be9216430, ; 1240 => org/xml/sax/EntityResolver
	i64 u0xf1923c91feb2cec5, ; 1241 => androidx/browser/customtabs/CustomTabColorSchemeParams
	i64 u0xf1eae814fc93ec98, ; 1242 => android/graphics/Shader$TileMode
	i64 u0xf21aa8d1473bceba, ; 1243 => androidx/coordinatorlayout/widget/CoordinatorLayout$Behavior
	i64 u0xf236b279159cd6de, ; 1244 => crc645d80431ce5f73f11/StructuredItemsViewAdapter_2
	i64 u0xf2952bad3c8f0233, ; 1245 => android/text/Editable
	i64 u0xf295fd61c06a6738, ; 1246 => android/view/View$OnHoverListener
	i64 u0xf2a0b652533c6f79, ; 1247 => crc645d80431ce5f73f11/EndSnapHelper
	i64 u0xf2ad8fd10ef13c07, ; 1248 => androidx/core/view/ViewGroupCompat
	i64 u0xf2cdc8dcdb853243, ; 1249 => androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory
	i64 u0xf323c9ddabd70266, ; 1250 => kotlin/jvm/functions/Function1
	i64 u0xf38608385d689955, ; 1251 => mono/android/runtime/JavaArray
	i64 u0xf39b9670d48a97bd, ; 1252 => com/google/android/material/datepicker/DateValidatorPointForward
	i64 u0xf3d4ab08aaf25ccb, ; 1253 => java/net/UnknownServiceException
	i64 u0xf3d9da552fe9a5a7, ; 1254 => mono/android/text/TextWatcherImplementor
	i64 u0xf3deb63e2d596087, ; 1255 => androidx/appcompat/widget/AppCompatEditText
	i64 u0xf44314212064bd78, ; 1256 => android/view/ViewConfiguration
	i64 u0xf5085ea57b8d83a4, ; 1257 => android/view/accessibility/AccessibilityEvent
	i64 u0xf52c07920492a796, ; 1258 => androidx/fragment/app/strictmode/FragmentStrictMode
	i64 u0xf53d4c1a6dbf311b, ; 1259 => android/text/Html
	i64 u0xf53ee7be68a59d41, ; 1260 => com/google/android/material/appbar/CollapsingToolbarLayout
	i64 u0xf54855065ce009bd, ; 1261 => android/content/pm/ConfigurationInfo
	i64 u0xf55223b6e3eecb56, ; 1262 => androidx/core/view/MenuItemCompat
	i64 u0xf55d9ff0318ff888, ; 1263 => androidx/core/view/WindowInsetsAnimationCompat$Callback
	i64 u0xf57171fdf29f5557, ; 1264 => androidx/appcompat/widget/Toolbar_NavigationOnClickEventDispatcher
	i64 u0xf57a883b87fe9056, ; 1265 => crc6488302ad6e9e4df1a/MauiAppCompatActivity
	i64 u0xf589cc0bcdc773a9, ; 1266 => mono/com/google/android/material/navigation/NavigationBarView_OnItemReselectedListenerImplementor
	i64 u0xf5bc8b9a77351ffc, ; 1267 => android/graphics/drawable/ShapeDrawable
	i64 u0xf61f943f0206ffef, ; 1268 => androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback
	i64 u0xf62a876be707d0b8, ; 1269 => crc645d80431ce5f73f11/RecyclerViewScrollListener_2
	i64 u0xf68f57f80c555315, ; 1270 => crc6452ffdc5b34af3a0f/MauiShapeableImageView
	i64 u0xf6a84ab2352c2e84, ; 1271 => java/util/function/ToLongFunction
	i64 u0xf7595172a9a58b85, ; 1272 => mono/androidx/appcompat/app/ActionBar_OnMenuVisibilityListenerImplementor
	i64 u0xf75d8dd75143511a, ; 1273 => androidx/core/view/accessibility/AccessibilityViewCommand$CommandArguments
	i64 u0xf7862eeeb4555ded, ; 1274 => crc64d03425a244440d8e/EmptyVirtualScrollRecyclerViewAdapter
	i64 u0xf7df86f1c9d8e4a3, ; 1275 => com/google/android/material/tabs/TabLayout$OnTabSelectedListener
	i64 u0xf8058f3d708eaf64, ; 1276 => android/text/style/SuperscriptSpan
	i64 u0xf85cbededb432844, ; 1277 => java/security/spec/EncodedKeySpec
	i64 u0xf86d1ada6f6d214a, ; 1278 => mono/com/google/android/material/appbar/AppBarLayout_LiftOnScrollListenerImplementor
	i64 u0xf8b58d965f4b27b4, ; 1279 => androidx/constraintlayout/widget/ConstraintSet
	i64 u0xf8ca4a570d78d8fe, ; 1280 => crc645d80431ce5f73f11/DataChangeObserver
	i64 u0xf8ce0ad191cefbc4, ; 1281 => androidx/core/view/ActionProvider
	i64 u0xf94d4578615969c7, ; 1282 => androidx/constraintlayout/motion/utils/ViewSpline
	i64 u0xf9665f0bb989fc04, ; 1283 => androidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat
	i64 u0xf9ad79a231c20217, ; 1284 => java/util/AbstractCollection
	i64 u0xf9e936b25401d5d4, ; 1285 => androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate
	i64 u0xfa1baa381b3f9cde, ; 1286 => mono/java/lang/Runnable
	i64 u0xfa1d5ed2f58367c8, ; 1287 => androidx/core/view/ViewPropertyAnimatorUpdateListener
	i64 u0xfaa2c879d63dad6e, ; 1288 => android/widget/Switch
	i64 u0xfac92c73e59de3a9, ; 1289 => crc6488302ad6e9e4df1a/MauiApplication_ActivityLifecycleCallbacks
	i64 u0xfaee1f89c751c767, ; 1290 => android/view/autofill/AutofillId
	i64 u0xfb0541dba11b69d9, ; 1291 => android/graphics/Color
	i64 u0xfb1a75ebb8190386, ; 1292 => androidx/constraintlayout/core/SolverVariable$Type
	i64 u0xfb7acb9a6ab88dfc, ; 1293 => android/view/GestureDetector$OnDoubleTapListener
	i64 u0xfb9909be06ff7396, ; 1294 => androidx/core/view/OnReceiveContentListener
	i64 u0xfb9a51a22eb2843f, ; 1295 => javax/security/cert/Certificate
	i64 u0xfbde04d5b5157c93, ; 1296 => androidx/lifecycle/Lifecycle$Event
	i64 u0xfbe9bfa5cc50fed6, ; 1297 => java/util/HashSet
	i64 u0xfc060ca599823d9a, ; 1298 => androidx/constraintlayout/core/motion/utils/TypedBundle
	i64 u0xfc16c38c998d430c, ; 1299 => kotlin/enums/EnumEntries
	i64 u0xfc406a5c9ae396f0, ; 1300 => crc64338477404e88479c/InnerGestureListener
	i64 u0xfc40c16a360aac93, ; 1301 => com/microsoft/maui/PlatformInterop
	i64 u0xfc64f6dc9166eaf2, ; 1302 => crc6452ffdc5b34af3a0f/MauiWebViewClient
	i64 u0xfcb3254d3921ac28, ; 1303 => androidx/appcompat/widget/DecorToolbar
	i64 u0xfcb507ff775c1269, ; 1304 => com/google/android/material/badge/BadgeDrawable
	i64 u0xfcefd984af922310, ; 1305 => android/opengl/GLDebugHelper
	i64 u0xfd12dc51a50090f4, ; 1306 => com/google/android/material/progressindicator/AnimatorDurationScaleProvider
	i64 u0xfd1d70fff40317f3, ; 1307 => androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomArray
	i64 u0xfd2b1a3de667eb51, ; 1308 => java/lang/Runnable
	i64 u0xfd45cc49d3236300, ; 1309 => android/os/IBinder$DeathRecipient
	i64 u0xfd4ff765c5f32a77, ; 1310 => crc640ec207abc449b2ca/ShellToolbarTracker_FlyoutIconDrawerDrawable
	i64 u0xfd582859e64f83db, ; 1311 => crc64e1fb321c08285b90/GroupedListViewAdapter
	i64 u0xfd6f34ffcf88aced, ; 1312 => androidx/core/widget/NestedScrollView
	i64 u0xfd830ff8e6ccffed, ; 1313 => android/widget/AdapterView$OnItemClickListener
	i64 u0xfd853b4373fcc7f1, ; 1314 => android/view/WindowMetrics
	i64 u0xfdc2b69062c565cd, ; 1315 => crc6405d3442bc172c5a3/NaluShellItemRenderer
	i64 u0xfdcaff9cf0f28f33, ; 1316 => crc640ec207abc449b2ca/ShellPageContainer
	i64 u0xfdf56d1e55549adf, ; 1317 => mono/androidx/recyclerview/widget/RecyclerView_RecyclerListenerImplementor
	i64 u0xfe07df0b35277433, ; 1318 => android/widget/LinearLayout$LayoutParams
	i64 u0xfe0d607c39ebbc46, ; 1319 => com/google/android/material/datepicker/MaterialPickerOnPositiveButtonClickListener
	i64 u0xfe650e5044af0a57, ; 1320 => crc64fcf28c0e24b4cc31/MaterialTimePickerDismissListener
	i64 u0xfe68c480236f4ca0, ; 1321 => androidx/constraintlayout/widget/ConstraintLayout$ValueModifier
	i64 u0xfe6b0b2cfdd593b8, ; 1322 => android/text/style/ForegroundColorSpan
	i64 u0xfe82461141d5a47e, ; 1323 => crc6452ffdc5b34af3a0f/MauiSearchView
	i64 u0xfebcdabf0ccfc548, ; 1324 => android/content/pm/ShortcutInfo$Builder
	i64 u0xfebf2b77f1940e7e, ; 1325 => java/security/PrivateKey
	i64 u0xfedc22e568a65326, ; 1326 => android/widget/TextView$OnEditorActionListener
	i64 u0xff079db13d3076a9, ; 1327 => androidx/core/content/ContextCompat
	i64 u0xff0ffe7d9ebcc822, ; 1328 => com/google/android/material/datepicker/DateValidatorPointBackward
	i64 u0xff162464bb050e98, ; 1329 => androidx/constraintlayout/core/ArrayRow$ArrayRowVariables
	i64 u0xff1fe60c1de18005, ; 1330 => javax/microedition/khronos/egl/EGLDisplay
	i64 u0xffd092c889d0e828, ; 1331 => com/google/android/material/bottomsheet/BottomSheetDialog
	i64 u0xfff33782bdf2bde2 ; 1332 => android/widget/CompoundButton$OnCheckedChangeListener
], align 16

@module0_managed_to_java = internal dso_local constant [19 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 289; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 456; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 630; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 828; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 1040; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 625; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 272; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 316; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 208; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 322; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 1024; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 18; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 31; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 481; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000021, ; uint32_t type_token_id
		i32 752; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000026, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 980; uint32_t java_map_index
	} ; 18
], align 16

@module0_managed_to_java_duplicates = internal dso_local constant [8 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 1040; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 272; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 316; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 208; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 1024; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 60; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000025, ; uint32_t type_token_id
		i32 244; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 362; uint32_t java_map_index
	} ; 7
], align 16

@module1_managed_to_java = internal dso_local constant [3 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 593; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 39; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1226; uint32_t java_map_index
	} ; 2
], align 16

@module2_managed_to_java = internal dso_local constant [17 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 570; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 987; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 317; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 895; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 213; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 792; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 436; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 961; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 560; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 862; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 824; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 797; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 1093; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 913; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 1086; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000021, ; uint32_t type_token_id
		i32 232; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 904; uint32_t java_map_index
	} ; 16
], align 16

@module2_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 570; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 797; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 824; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 913; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 232; uint32_t java_map_index
	} ; 4
], align 16

@module3_managed_to_java = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 841; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 1210; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 847; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 690; uint32_t java_map_index
	} ; 3
], align 16

@module3_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 1210; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 847; uint32_t java_map_index
	} ; 1
], align 16

@module4_managed_to_java = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000003, ; uint32_t type_token_id
		i32 1053; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 938; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 773; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 1078; uint32_t java_map_index
	} ; 3
], align 16

@module4_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 773; uint32_t java_map_index
	} ; 0
], align 4

@module5_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 1180; uint32_t java_map_index
	} ; 0
], align 4

@module5_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 1180; uint32_t java_map_index
	} ; 0
], align 4

@module6_managed_to_java = internal dso_local constant [9 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 724; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1159; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 146; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 869; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 837; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 817; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 607; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 228; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 59; uint32_t java_map_index
	} ; 8
], align 16

@module6_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 724; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 1159; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 837; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 228; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 607; uint32_t java_map_index
	} ; 4
], align 16

@module7_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 1197; uint32_t java_map_index
	} ; 0
], align 4

@module8_managed_to_java = internal dso_local constant [545 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 923; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 515; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x020000c9, ; uint32_t type_token_id
		i32 245; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x020000cb, ; uint32_t type_token_id
		i32 849; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x020000cd, ; uint32_t type_token_id
		i32 279; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x020000cf, ; uint32_t type_token_id
		i32 1240; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 38; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 1091; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 1060; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 395; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 426; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x020000d9, ; uint32_t type_token_id
		i32 848; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 1295; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 224; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000df, ; uint32_t type_token_id
		i32 648; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 183; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 1216; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 709; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 844; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 1128; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 960; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 6; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 19; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 871; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 125; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000f3, ; uint32_t type_token_id
		i32 1096; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000f5, ; uint32_t type_token_id
		i32 851; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 1221; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 106; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 1330; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000ff, ; uint32_t type_token_id
		i32 419; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000101, ; uint32_t type_token_id
		i32 288; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000102, ; uint32_t type_token_id
		i32 261; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000104, ; uint32_t type_token_id
		i32 1065; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000105, ; uint32_t type_token_id
		i32 196; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000106, ; uint32_t type_token_id
		i32 933; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x02000108, ; uint32_t type_token_id
		i32 1154; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 572; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 210; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x0200010e, ; uint32_t type_token_id
		i32 622; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000110, ; uint32_t type_token_id
		i32 430; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000114, ; uint32_t type_token_id
		i32 1141; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000116, ; uint32_t type_token_id
		i32 200; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000117, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000119, ; uint32_t type_token_id
		i32 400; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x0200011b, ; uint32_t type_token_id
		i32 207; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 970; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 328; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x0200011f, ; uint32_t type_token_id
		i32 1071; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000121, ; uint32_t type_token_id
		i32 633; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x02000122, ; uint32_t type_token_id
		i32 916; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000123, ; uint32_t type_token_id
		i32 1172; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000124, ; uint32_t type_token_id
		i32 242; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000126, ; uint32_t type_token_id
		i32 345; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000129, ; uint32_t type_token_id
		i32 1009; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x0200012b, ; uint32_t type_token_id
		i32 936; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x0200012c, ; uint32_t type_token_id
		i32 0; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 229; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000130, ; uint32_t type_token_id
		i32 1313; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000133, ; uint32_t type_token_id
		i32 1022; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x02000134, ; uint32_t type_token_id
		i32 1173; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000136, ; uint32_t type_token_id
		i32 612; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x02000139, ; uint32_t type_token_id
		i32 7; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x0200013d, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 1018; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 465; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000140, ; uint32_t type_token_id
		i32 859; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000141, ; uint32_t type_token_id
		i32 1326; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000144, ; uint32_t type_token_id
		i32 977; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000148, ; uint32_t type_token_id
		i32 615; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000149, ; uint32_t type_token_id
		i32 236; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x0200014e, ; uint32_t type_token_id
		i32 965; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x0200014f, ; uint32_t type_token_id
		i32 418; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x02000151, ; uint32_t type_token_id
		i32 1016; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x02000152, ; uint32_t type_token_id
		i32 1332; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x02000155, ; uint32_t type_token_id
		i32 628; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x0200015a, ; uint32_t type_token_id
		i32 1192; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x0200015b, ; uint32_t type_token_id
		i32 220; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x0200015c, ; uint32_t type_token_id
		i32 754; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x0200015d, ; uint32_t type_token_id
		i32 1088; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x0200015f, ; uint32_t type_token_id
		i32 62; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x02000160, ; uint32_t type_token_id
		i32 501; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x02000161, ; uint32_t type_token_id
		i32 1208; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x02000162, ; uint32_t type_token_id
		i32 52; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x02000164, ; uint32_t type_token_id
		i32 1151; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x02000166, ; uint32_t type_token_id
		i32 767; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x02000168, ; uint32_t type_token_id
		i32 87; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x0200016a, ; uint32_t type_token_id
		i32 718; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x0200016b, ; uint32_t type_token_id
		i32 1168; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x0200016c, ; uint32_t type_token_id
		i32 406; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x0200016d, ; uint32_t type_token_id
		i32 804; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x0200016f, ; uint32_t type_token_id
		i32 982; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000171, ; uint32_t type_token_id
		i32 1229; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000172, ; uint32_t type_token_id
		i32 1318; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000173, ; uint32_t type_token_id
		i32 211; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000175, ; uint32_t type_token_id
		i32 825; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x02000176, ; uint32_t type_token_id
		i32 835; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x02000177, ; uint32_t type_token_id
		i32 131; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000179, ; uint32_t type_token_id
		i32 219; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x0200017a, ; uint32_t type_token_id
		i32 993; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x0200017b, ; uint32_t type_token_id
		i32 620; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x0200017d, ; uint32_t type_token_id
		i32 1288; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x0200017e, ; uint32_t type_token_id
		i32 969; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x0200017f, ; uint32_t type_token_id
		i32 1033; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x02000182, ; uint32_t type_token_id
		i32 1098; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x02000183, ; uint32_t type_token_id
		i32 167; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x02000185, ; uint32_t type_token_id
		i32 284; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000186, ; uint32_t type_token_id
		i32 919; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x02000187, ; uint32_t type_token_id
		i32 1160; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x02000188, ; uint32_t type_token_id
		i32 653; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x02000189, ; uint32_t type_token_id
		i32 685; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x0200018c, ; uint32_t type_token_id
		i32 1254; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x0200018e, ; uint32_t type_token_id
		i32 1259; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x0200018f, ; uint32_t type_token_id
		i32 305; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x02000191, ; uint32_t type_token_id
		i32 75; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x02000193, ; uint32_t type_token_id
		i32 1245; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x02000197, ; uint32_t type_token_id
		i32 802; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x0200019a, ; uint32_t type_token_id
		i32 275; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x0200019b, ; uint32_t type_token_id
		i32 69; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x0200019d, ; uint32_t type_token_id
		i32 1169; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x020001a0, ; uint32_t type_token_id
		i32 799; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x020001a3, ; uint32_t type_token_id
		i32 735; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x020001a6, ; uint32_t type_token_id
		i32 404; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x020001a8, ; uint32_t type_token_id
		i32 866; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 649; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 523; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x020001ae, ; uint32_t type_token_id
		i32 968; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 375; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x020001b2, ; uint32_t type_token_id
		i32 84; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x020001b5, ; uint32_t type_token_id
		i32 343; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 313; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x020001b7, ; uint32_t type_token_id
		i32 254; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x020001b8, ; uint32_t type_token_id
		i32 234; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x020001b9, ; uint32_t type_token_id
		i32 550; uint32_t java_map_index
	}, ; 135
	%struct.TypeMapModuleEntry {
		i32 u0x020001ba, ; uint32_t type_token_id
		i32 939; uint32_t java_map_index
	}, ; 136
	%struct.TypeMapModuleEntry {
		i32 u0x020001bb, ; uint32_t type_token_id
		i32 238; uint32_t java_map_index
	}, ; 137
	%struct.TypeMapModuleEntry {
		i32 u0x020001bc, ; uint32_t type_token_id
		i32 744; uint32_t java_map_index
	}, ; 138
	%struct.TypeMapModuleEntry {
		i32 u0x020001bd, ; uint32_t type_token_id
		i32 21; uint32_t java_map_index
	}, ; 139
	%struct.TypeMapModuleEntry {
		i32 u0x020001bf, ; uint32_t type_token_id
		i32 677; uint32_t java_map_index
	}, ; 140
	%struct.TypeMapModuleEntry {
		i32 u0x020001c1, ; uint32_t type_token_id
		i32 1322; uint32_t java_map_index
	}, ; 141
	%struct.TypeMapModuleEntry {
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 691; uint32_t java_map_index
	}, ; 142
	%struct.TypeMapModuleEntry {
		i32 u0x020001c4, ; uint32_t type_token_id
		i32 778; uint32_t java_map_index
	}, ; 143
	%struct.TypeMapModuleEntry {
		i32 u0x020001c6, ; uint32_t type_token_id
		i32 241; uint32_t java_map_index
	}, ; 144
	%struct.TypeMapModuleEntry {
		i32 u0x020001c8, ; uint32_t type_token_id
		i32 115; uint32_t java_map_index
	}, ; 145
	%struct.TypeMapModuleEntry {
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 758; uint32_t java_map_index
	}, ; 146
	%struct.TypeMapModuleEntry {
		i32 u0x020001cb, ; uint32_t type_token_id
		i32 624; uint32_t java_map_index
	}, ; 147
	%struct.TypeMapModuleEntry {
		i32 u0x020001cc, ; uint32_t type_token_id
		i32 571; uint32_t java_map_index
	}, ; 148
	%struct.TypeMapModuleEntry {
		i32 u0x020001cd, ; uint32_t type_token_id
		i32 1276; uint32_t java_map_index
	}, ; 149
	%struct.TypeMapModuleEntry {
		i32 u0x020001ce, ; uint32_t type_token_id
		i32 386; uint32_t java_map_index
	}, ; 150
	%struct.TypeMapModuleEntry {
		i32 u0x020001cf, ; uint32_t type_token_id
		i32 422; uint32_t java_map_index
	}, ; 151
	%struct.TypeMapModuleEntry {
		i32 u0x020001d0, ; uint32_t type_token_id
		i32 1164; uint32_t java_map_index
	}, ; 152
	%struct.TypeMapModuleEntry {
		i32 u0x020001d2, ; uint32_t type_token_id
		i32 308; uint32_t java_map_index
	}, ; 153
	%struct.TypeMapModuleEntry {
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 293; uint32_t java_map_index
	}, ; 154
	%struct.TypeMapModuleEntry {
		i32 u0x020001d5, ; uint32_t type_token_id
		i32 265; uint32_t java_map_index
	}, ; 155
	%struct.TypeMapModuleEntry {
		i32 u0x020001d7, ; uint32_t type_token_id
		i32 25; uint32_t java_map_index
	}, ; 156
	%struct.TypeMapModuleEntry {
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 158; uint32_t java_map_index
	}, ; 157
	%struct.TypeMapModuleEntry {
		i32 u0x020001db, ; uint32_t type_token_id
		i32 330; uint32_t java_map_index
	}, ; 158
	%struct.TypeMapModuleEntry {
		i32 u0x020001dd, ; uint32_t type_token_id
		i32 632; uint32_t java_map_index
	}, ; 159
	%struct.TypeMapModuleEntry {
		i32 u0x020001de, ; uint32_t type_token_id
		i32 1072; uint32_t java_map_index
	}, ; 160
	%struct.TypeMapModuleEntry {
		i32 u0x020001df, ; uint32_t type_token_id
		i32 129; uint32_t java_map_index
	}, ; 161
	%struct.TypeMapModuleEntry {
		i32 u0x020001e0, ; uint32_t type_token_id
		i32 177; uint32_t java_map_index
	}, ; 162
	%struct.TypeMapModuleEntry {
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 1305; uint32_t java_map_index
	}, ; 163
	%struct.TypeMapModuleEntry {
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 779; uint32_t java_map_index
	}, ; 164
	%struct.TypeMapModuleEntry {
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 4; uint32_t java_map_index
	}, ; 165
	%struct.TypeMapModuleEntry {
		i32 u0x020001e6, ; uint32_t type_token_id
		i32 840; uint32_t java_map_index
	}, ; 166
	%struct.TypeMapModuleEntry {
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 170; uint32_t java_map_index
	}, ; 167
	%struct.TypeMapModuleEntry {
		i32 u0x020001e9, ; uint32_t type_token_id
		i32 597; uint32_t java_map_index
	}, ; 168
	%struct.TypeMapModuleEntry {
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 136; uint32_t java_map_index
	}, ; 169
	%struct.TypeMapModuleEntry {
		i32 u0x020001eb, ; uint32_t type_token_id
		i32 56; uint32_t java_map_index
	}, ; 170
	%struct.TypeMapModuleEntry {
		i32 u0x020001ec, ; uint32_t type_token_id
		i32 1032; uint32_t java_map_index
	}, ; 171
	%struct.TypeMapModuleEntry {
		i32 u0x020001ed, ; uint32_t type_token_id
		i32 1087; uint32_t java_map_index
	}, ; 172
	%struct.TypeMapModuleEntry {
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 445; uint32_t java_map_index
	}, ; 173
	%struct.TypeMapModuleEntry {
		i32 u0x020001f0, ; uint32_t type_token_id
		i32 458; uint32_t java_map_index
	}, ; 174
	%struct.TypeMapModuleEntry {
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 49; uint32_t java_map_index
	}, ; 175
	%struct.TypeMapModuleEntry {
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 464; uint32_t java_map_index
	}, ; 176
	%struct.TypeMapModuleEntry {
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 1309; uint32_t java_map_index
	}, ; 177
	%struct.TypeMapModuleEntry {
		i32 u0x020001f5, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	}, ; 178
	%struct.TypeMapModuleEntry {
		i32 u0x020001f6, ; uint32_t type_token_id
		i32 415; uint32_t java_map_index
	}, ; 179
	%struct.TypeMapModuleEntry {
		i32 u0x020001f9, ; uint32_t type_token_id
		i32 173; uint32_t java_map_index
	}, ; 180
	%struct.TypeMapModuleEntry {
		i32 u0x020001fb, ; uint32_t type_token_id
		i32 788; uint32_t java_map_index
	}, ; 181
	%struct.TypeMapModuleEntry {
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 1144; uint32_t java_map_index
	}, ; 182
	%struct.TypeMapModuleEntry {
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 166; uint32_t java_map_index
	}, ; 183
	%struct.TypeMapModuleEntry {
		i32 u0x02000200, ; uint32_t type_token_id
		i32 967; uint32_t java_map_index
	}, ; 184
	%struct.TypeMapModuleEntry {
		i32 u0x02000201, ; uint32_t type_token_id
		i32 654; uint32_t java_map_index
	}, ; 185
	%struct.TypeMapModuleEntry {
		i32 u0x02000203, ; uint32_t type_token_id
		i32 97; uint32_t java_map_index
	}, ; 186
	%struct.TypeMapModuleEntry {
		i32 u0x02000205, ; uint32_t type_token_id
		i32 239; uint32_t java_map_index
	}, ; 187
	%struct.TypeMapModuleEntry {
		i32 u0x02000206, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 188
	%struct.TypeMapModuleEntry {
		i32 u0x02000207, ; uint32_t type_token_id
		i32 127; uint32_t java_map_index
	}, ; 189
	%struct.TypeMapModuleEntry {
		i32 u0x02000209, ; uint32_t type_token_id
		i32 212; uint32_t java_map_index
	}, ; 190
	%struct.TypeMapModuleEntry {
		i32 u0x0200020a, ; uint32_t type_token_id
		i32 823; uint32_t java_map_index
	}, ; 191
	%struct.TypeMapModuleEntry {
		i32 u0x0200020b, ; uint32_t type_token_id
		i32 344; uint32_t java_map_index
	}, ; 192
	%struct.TypeMapModuleEntry {
		i32 u0x0200020e, ; uint32_t type_token_id
		i32 48; uint32_t java_map_index
	}, ; 193
	%struct.TypeMapModuleEntry {
		i32 u0x0200020f, ; uint32_t type_token_id
		i32 168; uint32_t java_map_index
	}, ; 194
	%struct.TypeMapModuleEntry {
		i32 u0x02000215, ; uint32_t type_token_id
		i32 292; uint32_t java_map_index
	}, ; 195
	%struct.TypeMapModuleEntry {
		i32 u0x02000217, ; uint32_t type_token_id
		i32 826; uint32_t java_map_index
	}, ; 196
	%struct.TypeMapModuleEntry {
		i32 u0x02000219, ; uint32_t type_token_id
		i32 918; uint32_t java_map_index
	}, ; 197
	%struct.TypeMapModuleEntry {
		i32 u0x0200021a, ; uint32_t type_token_id
		i32 953; uint32_t java_map_index
	}, ; 198
	%struct.TypeMapModuleEntry {
		i32 u0x0200021b, ; uint32_t type_token_id
		i32 1106; uint32_t java_map_index
	}, ; 199
	%struct.TypeMapModuleEntry {
		i32 u0x0200021c, ; uint32_t type_token_id
		i32 303; uint32_t java_map_index
	}, ; 200
	%struct.TypeMapModuleEntry {
		i32 u0x0200021d, ; uint32_t type_token_id
		i32 1052; uint32_t java_map_index
	}, ; 201
	%struct.TypeMapModuleEntry {
		i32 u0x0200021e, ; uint32_t type_token_id
		i32 839; uint32_t java_map_index
	}, ; 202
	%struct.TypeMapModuleEntry {
		i32 u0x02000222, ; uint32_t type_token_id
		i32 951; uint32_t java_map_index
	}, ; 203
	%struct.TypeMapModuleEntry {
		i32 u0x02000223, ; uint32_t type_token_id
		i32 1037; uint32_t java_map_index
	}, ; 204
	%struct.TypeMapModuleEntry {
		i32 u0x02000225, ; uint32_t type_token_id
		i32 423; uint32_t java_map_index
	}, ; 205
	%struct.TypeMapModuleEntry {
		i32 u0x02000226, ; uint32_t type_token_id
		i32 1182; uint32_t java_map_index
	}, ; 206
	%struct.TypeMapModuleEntry {
		i32 u0x02000228, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 207
	%struct.TypeMapModuleEntry {
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 1225; uint32_t java_map_index
	}, ; 208
	%struct.TypeMapModuleEntry {
		i32 u0x0200022c, ; uint32_t type_token_id
		i32 1246; uint32_t java_map_index
	}, ; 209
	%struct.TypeMapModuleEntry {
		i32 u0x0200022e, ; uint32_t type_token_id
		i32 371; uint32_t java_map_index
	}, ; 210
	%struct.TypeMapModuleEntry {
		i32 u0x02000231, ; uint32_t type_token_id
		i32 941; uint32_t java_map_index
	}, ; 211
	%struct.TypeMapModuleEntry {
		i32 u0x02000232, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 212
	%struct.TypeMapModuleEntry {
		i32 u0x02000235, ; uint32_t type_token_id
		i32 1063; uint32_t java_map_index
	}, ; 213
	%struct.TypeMapModuleEntry {
		i32 u0x02000236, ; uint32_t type_token_id
		i32 341; uint32_t java_map_index
	}, ; 214
	%struct.TypeMapModuleEntry {
		i32 u0x02000238, ; uint32_t type_token_id
		i32 336; uint32_t java_map_index
	}, ; 215
	%struct.TypeMapModuleEntry {
		i32 u0x0200023b, ; uint32_t type_token_id
		i32 813; uint32_t java_map_index
	}, ; 216
	%struct.TypeMapModuleEntry {
		i32 u0x0200023c, ; uint32_t type_token_id
		i32 1190; uint32_t java_map_index
	}, ; 217
	%struct.TypeMapModuleEntry {
		i32 u0x0200023f, ; uint32_t type_token_id
		i32 925; uint32_t java_map_index
	}, ; 218
	%struct.TypeMapModuleEntry {
		i32 u0x02000251, ; uint32_t type_token_id
		i32 475; uint32_t java_map_index
	}, ; 219
	%struct.TypeMapModuleEntry {
		i32 u0x02000252, ; uint32_t type_token_id
		i32 287; uint32_t java_map_index
	}, ; 220
	%struct.TypeMapModuleEntry {
		i32 u0x02000253, ; uint32_t type_token_id
		i32 562; uint32_t java_map_index
	}, ; 221
	%struct.TypeMapModuleEntry {
		i32 u0x02000254, ; uint32_t type_token_id
		i32 668; uint32_t java_map_index
	}, ; 222
	%struct.TypeMapModuleEntry {
		i32 u0x02000255, ; uint32_t type_token_id
		i32 1199; uint32_t java_map_index
	}, ; 223
	%struct.TypeMapModuleEntry {
		i32 u0x02000257, ; uint32_t type_token_id
		i32 950; uint32_t java_map_index
	}, ; 224
	%struct.TypeMapModuleEntry {
		i32 u0x02000258, ; uint32_t type_token_id
		i32 1175; uint32_t java_map_index
	}, ; 225
	%struct.TypeMapModuleEntry {
		i32 u0x0200025a, ; uint32_t type_token_id
		i32 731; uint32_t java_map_index
	}, ; 226
	%struct.TypeMapModuleEntry {
		i32 u0x0200025b, ; uint32_t type_token_id
		i32 606; uint32_t java_map_index
	}, ; 227
	%struct.TypeMapModuleEntry {
		i32 u0x0200025f, ; uint32_t type_token_id
		i32 470; uint32_t java_map_index
	}, ; 228
	%struct.TypeMapModuleEntry {
		i32 u0x02000262, ; uint32_t type_token_id
		i32 468; uint32_t java_map_index
	}, ; 229
	%struct.TypeMapModuleEntry {
		i32 u0x02000263, ; uint32_t type_token_id
		i32 113; uint32_t java_map_index
	}, ; 230
	%struct.TypeMapModuleEntry {
		i32 u0x02000264, ; uint32_t type_token_id
		i32 805; uint32_t java_map_index
	}, ; 231
	%struct.TypeMapModuleEntry {
		i32 u0x02000266, ; uint32_t type_token_id
		i32 644; uint32_t java_map_index
	}, ; 232
	%struct.TypeMapModuleEntry {
		i32 u0x02000268, ; uint32_t type_token_id
		i32 117; uint32_t java_map_index
	}, ; 233
	%struct.TypeMapModuleEntry {
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 451; uint32_t java_map_index
	}, ; 234
	%struct.TypeMapModuleEntry {
		i32 u0x0200026d, ; uint32_t type_token_id
		i32 1293; uint32_t java_map_index
	}, ; 235
	%struct.TypeMapModuleEntry {
		i32 u0x0200026f, ; uint32_t type_token_id
		i32 332; uint32_t java_map_index
	}, ; 236
	%struct.TypeMapModuleEntry {
		i32 u0x02000272, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 237
	%struct.TypeMapModuleEntry {
		i32 u0x02000274, ; uint32_t type_token_id
		i32 1138; uint32_t java_map_index
	}, ; 238
	%struct.TypeMapModuleEntry {
		i32 u0x02000276, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 239
	%struct.TypeMapModuleEntry {
		i32 u0x02000279, ; uint32_t type_token_id
		i32 338; uint32_t java_map_index
	}, ; 240
	%struct.TypeMapModuleEntry {
		i32 u0x0200027b, ; uint32_t type_token_id
		i32 526; uint32_t java_map_index
	}, ; 241
	%struct.TypeMapModuleEntry {
		i32 u0x0200027d, ; uint32_t type_token_id
		i32 1051; uint32_t java_map_index
	}, ; 242
	%struct.TypeMapModuleEntry {
		i32 u0x02000281, ; uint32_t type_token_id
		i32 187; uint32_t java_map_index
	}, ; 243
	%struct.TypeMapModuleEntry {
		i32 u0x02000283, ; uint32_t type_token_id
		i32 995; uint32_t java_map_index
	}, ; 244
	%struct.TypeMapModuleEntry {
		i32 u0x02000285, ; uint32_t type_token_id
		i32 492; uint32_t java_map_index
	}, ; 245
	%struct.TypeMapModuleEntry {
		i32 u0x02000287, ; uint32_t type_token_id
		i32 385; uint32_t java_map_index
	}, ; 246
	%struct.TypeMapModuleEntry {
		i32 u0x02000289, ; uint32_t type_token_id
		i32 1039; uint32_t java_map_index
	}, ; 247
	%struct.TypeMapModuleEntry {
		i32 u0x0200028b, ; uint32_t type_token_id
		i32 745; uint32_t java_map_index
	}, ; 248
	%struct.TypeMapModuleEntry {
		i32 u0x0200028d, ; uint32_t type_token_id
		i32 329; uint32_t java_map_index
	}, ; 249
	%struct.TypeMapModuleEntry {
		i32 u0x0200028f, ; uint32_t type_token_id
		i32 997; uint32_t java_map_index
	}, ; 250
	%struct.TypeMapModuleEntry {
		i32 u0x02000291, ; uint32_t type_token_id
		i32 152; uint32_t java_map_index
	}, ; 251
	%struct.TypeMapModuleEntry {
		i32 u0x02000293, ; uint32_t type_token_id
		i32 104; uint32_t java_map_index
	}, ; 252
	%struct.TypeMapModuleEntry {
		i32 u0x02000294, ; uint32_t type_token_id
		i32 135; uint32_t java_map_index
	}, ; 253
	%struct.TypeMapModuleEntry {
		i32 u0x02000297, ; uint32_t type_token_id
		i32 452; uint32_t java_map_index
	}, ; 254
	%struct.TypeMapModuleEntry {
		i32 u0x02000299, ; uint32_t type_token_id
		i32 900; uint32_t java_map_index
	}, ; 255
	%struct.TypeMapModuleEntry {
		i32 u0x0200029a, ; uint32_t type_token_id
		i32 542; uint32_t java_map_index
	}, ; 256
	%struct.TypeMapModuleEntry {
		i32 u0x020002a2, ; uint32_t type_token_id
		i32 734; uint32_t java_map_index
	}, ; 257
	%struct.TypeMapModuleEntry {
		i32 u0x020002a8, ; uint32_t type_token_id
		i32 40; uint32_t java_map_index
	}, ; 258
	%struct.TypeMapModuleEntry {
		i32 u0x020002ab, ; uint32_t type_token_id
		i32 460; uint32_t java_map_index
	}, ; 259
	%struct.TypeMapModuleEntry {
		i32 u0x020002ac, ; uint32_t type_token_id
		i32 603; uint32_t java_map_index
	}, ; 260
	%struct.TypeMapModuleEntry {
		i32 u0x020002ae, ; uint32_t type_token_id
		i32 1029; uint32_t java_map_index
	}, ; 261
	%struct.TypeMapModuleEntry {
		i32 u0x020002b0, ; uint32_t type_token_id
		i32 214; uint32_t java_map_index
	}, ; 262
	%struct.TypeMapModuleEntry {
		i32 u0x020002b3, ; uint32_t type_token_id
		i32 394; uint32_t java_map_index
	}, ; 263
	%struct.TypeMapModuleEntry {
		i32 u0x020002b4, ; uint32_t type_token_id
		i32 706; uint32_t java_map_index
	}, ; 264
	%struct.TypeMapModuleEntry {
		i32 u0x020002b7, ; uint32_t type_token_id
		i32 843; uint32_t java_map_index
	}, ; 265
	%struct.TypeMapModuleEntry {
		i32 u0x020002ba, ; uint32_t type_token_id
		i32 659; uint32_t java_map_index
	}, ; 266
	%struct.TypeMapModuleEntry {
		i32 u0x020002bb, ; uint32_t type_token_id
		i32 66; uint32_t java_map_index
	}, ; 267
	%struct.TypeMapModuleEntry {
		i32 u0x020002bd, ; uint32_t type_token_id
		i32 1256; uint32_t java_map_index
	}, ; 268
	%struct.TypeMapModuleEntry {
		i32 u0x020002be, ; uint32_t type_token_id
		i32 333; uint32_t java_map_index
	}, ; 269
	%struct.TypeMapModuleEntry {
		i32 u0x020002bf, ; uint32_t type_token_id
		i32 689; uint32_t java_map_index
	}, ; 270
	%struct.TypeMapModuleEntry {
		i32 u0x020002c0, ; uint32_t type_token_id
		i32 16; uint32_t java_map_index
	}, ; 271
	%struct.TypeMapModuleEntry {
		i32 u0x020002c1, ; uint32_t type_token_id
		i32 672; uint32_t java_map_index
	}, ; 272
	%struct.TypeMapModuleEntry {
		i32 u0x020002c5, ; uint32_t type_token_id
		i32 798; uint32_t java_map_index
	}, ; 273
	%struct.TypeMapModuleEntry {
		i32 u0x020002ca, ; uint32_t type_token_id
		i32 1046; uint32_t java_map_index
	}, ; 274
	%struct.TypeMapModuleEntry {
		i32 u0x020002cc, ; uint32_t type_token_id
		i32 1147; uint32_t java_map_index
	}, ; 275
	%struct.TypeMapModuleEntry {
		i32 u0x020002cf, ; uint32_t type_token_id
		i32 932; uint32_t java_map_index
	}, ; 276
	%struct.TypeMapModuleEntry {
		i32 u0x020002d0, ; uint32_t type_token_id
		i32 1099; uint32_t java_map_index
	}, ; 277
	%struct.TypeMapModuleEntry {
		i32 u0x020002d1, ; uint32_t type_token_id
		i32 686; uint32_t java_map_index
	}, ; 278
	%struct.TypeMapModuleEntry {
		i32 u0x020002d2, ; uint32_t type_token_id
		i32 1314; uint32_t java_map_index
	}, ; 279
	%struct.TypeMapModuleEntry {
		i32 u0x020002d3, ; uint32_t type_token_id
		i32 325; uint32_t java_map_index
	}, ; 280
	%struct.TypeMapModuleEntry {
		i32 u0x020002d5, ; uint32_t type_token_id
		i32 1290; uint32_t java_map_index
	}, ; 281
	%struct.TypeMapModuleEntry {
		i32 u0x020002d6, ; uint32_t type_token_id
		i32 139; uint32_t java_map_index
	}, ; 282
	%struct.TypeMapModuleEntry {
		i32 u0x020002d7, ; uint32_t type_token_id
		i32 295; uint32_t java_map_index
	}, ; 283
	%struct.TypeMapModuleEntry {
		i32 u0x020002dc, ; uint32_t type_token_id
		i32 44; uint32_t java_map_index
	}, ; 284
	%struct.TypeMapModuleEntry {
		i32 u0x020002e1, ; uint32_t type_token_id
		i32 989; uint32_t java_map_index
	}, ; 285
	%struct.TypeMapModuleEntry {
		i32 u0x020002e2, ; uint32_t type_token_id
		i32 301; uint32_t java_map_index
	}, ; 286
	%struct.TypeMapModuleEntry {
		i32 u0x020002e3, ; uint32_t type_token_id
		i32 355; uint32_t java_map_index
	}, ; 287
	%struct.TypeMapModuleEntry {
		i32 u0x020002e5, ; uint32_t type_token_id
		i32 1135; uint32_t java_map_index
	}, ; 288
	%struct.TypeMapModuleEntry {
		i32 u0x020002e6, ; uint32_t type_token_id
		i32 906; uint32_t java_map_index
	}, ; 289
	%struct.TypeMapModuleEntry {
		i32 u0x020002e8, ; uint32_t type_token_id
		i32 273; uint32_t java_map_index
	}, ; 290
	%struct.TypeMapModuleEntry {
		i32 u0x020002e9, ; uint32_t type_token_id
		i32 137; uint32_t java_map_index
	}, ; 291
	%struct.TypeMapModuleEntry {
		i32 u0x020002ed, ; uint32_t type_token_id
		i32 1257; uint32_t java_map_index
	}, ; 292
	%struct.TypeMapModuleEntry {
		i32 u0x020002ee, ; uint32_t type_token_id
		i32 312; uint32_t java_map_index
	}, ; 293
	%struct.TypeMapModuleEntry {
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 147; uint32_t java_map_index
	}, ; 294
	%struct.TypeMapModuleEntry {
		i32 u0x020002f0, ; uint32_t type_token_id
		i32 441; uint32_t java_map_index
	}, ; 295
	%struct.TypeMapModuleEntry {
		i32 u0x020002f1, ; uint32_t type_token_id
		i32 1025; uint32_t java_map_index
	}, ; 296
	%struct.TypeMapModuleEntry {
		i32 u0x0200030a, ; uint32_t type_token_id
		i32 785; uint32_t java_map_index
	}, ; 297
	%struct.TypeMapModuleEntry {
		i32 u0x0200030d, ; uint32_t type_token_id
		i32 1251; uint32_t java_map_index
	}, ; 298
	%struct.TypeMapModuleEntry {
		i32 u0x0200030f, ; uint32_t type_token_id
		i32 1035; uint32_t java_map_index
	}, ; 299
	%struct.TypeMapModuleEntry {
		i32 u0x02000311, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 300
	%struct.TypeMapModuleEntry {
		i32 u0x0200031a, ; uint32_t type_token_id
		i32 643; uint32_t java_map_index
	}, ; 301
	%struct.TypeMapModuleEntry {
		i32 u0x0200031c, ; uint32_t type_token_id
		i32 68; uint32_t java_map_index
	}, ; 302
	%struct.TypeMapModuleEntry {
		i32 u0x0200031d, ; uint32_t type_token_id
		i32 331; uint32_t java_map_index
	}, ; 303
	%struct.TypeMapModuleEntry {
		i32 u0x0200031e, ; uint32_t type_token_id
		i32 1297; uint32_t java_map_index
	}, ; 304
	%struct.TypeMapModuleEntry {
		i32 u0x0200032a, ; uint32_t type_token_id
		i32 742; uint32_t java_map_index
	}, ; 305
	%struct.TypeMapModuleEntry {
		i32 u0x02000334, ; uint32_t type_token_id
		i32 880; uint32_t java_map_index
	}, ; 306
	%struct.TypeMapModuleEntry {
		i32 u0x02000335, ; uint32_t type_token_id
		i32 402; uint32_t java_map_index
	}, ; 307
	%struct.TypeMapModuleEntry {
		i32 u0x02000337, ; uint32_t type_token_id
		i32 991; uint32_t java_map_index
	}, ; 308
	%struct.TypeMapModuleEntry {
		i32 u0x02000339, ; uint32_t type_token_id
		i32 528; uint32_t java_map_index
	}, ; 309
	%struct.TypeMapModuleEntry {
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 775; uint32_t java_map_index
	}, ; 310
	%struct.TypeMapModuleEntry {
		i32 u0x0200033c, ; uint32_t type_token_id
		i32 563; uint32_t java_map_index
	}, ; 311
	%struct.TypeMapModuleEntry {
		i32 u0x0200033f, ; uint32_t type_token_id
		i32 882; uint32_t java_map_index
	}, ; 312
	%struct.TypeMapModuleEntry {
		i32 u0x02000341, ; uint32_t type_token_id
		i32 128; uint32_t java_map_index
	}, ; 313
	%struct.TypeMapModuleEntry {
		i32 u0x02000342, ; uint32_t type_token_id
		i32 225; uint32_t java_map_index
	}, ; 314
	%struct.TypeMapModuleEntry {
		i32 u0x02000343, ; uint32_t type_token_id
		i32 252; uint32_t java_map_index
	}, ; 315
	%struct.TypeMapModuleEntry {
		i32 u0x02000344, ; uint32_t type_token_id
		i32 604; uint32_t java_map_index
	}, ; 316
	%struct.TypeMapModuleEntry {
		i32 u0x02000345, ; uint32_t type_token_id
		i32 444; uint32_t java_map_index
	}, ; 317
	%struct.TypeMapModuleEntry {
		i32 u0x02000346, ; uint32_t type_token_id
		i32 1291; uint32_t java_map_index
	}, ; 318
	%struct.TypeMapModuleEntry {
		i32 u0x02000347, ; uint32_t type_token_id
		i32 327; uint32_t java_map_index
	}, ; 319
	%struct.TypeMapModuleEntry {
		i32 u0x02000349, ; uint32_t type_token_id
		i32 979; uint32_t java_map_index
	}, ; 320
	%struct.TypeMapModuleEntry {
		i32 u0x0200034a, ; uint32_t type_token_id
		i32 487; uint32_t java_map_index
	}, ; 321
	%struct.TypeMapModuleEntry {
		i32 u0x0200034b, ; uint32_t type_token_id
		i32 585; uint32_t java_map_index
	}, ; 322
	%struct.TypeMapModuleEntry {
		i32 u0x0200034c, ; uint32_t type_token_id
		i32 307; uint32_t java_map_index
	}, ; 323
	%struct.TypeMapModuleEntry {
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 928; uint32_t java_map_index
	}, ; 324
	%struct.TypeMapModuleEntry {
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 761; uint32_t java_map_index
	}, ; 325
	%struct.TypeMapModuleEntry {
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 1134; uint32_t java_map_index
	}, ; 326
	%struct.TypeMapModuleEntry {
		i32 u0x02000350, ; uint32_t type_token_id
		i32 513; uint32_t java_map_index
	}, ; 327
	%struct.TypeMapModuleEntry {
		i32 u0x02000351, ; uint32_t type_token_id
		i32 864; uint32_t java_map_index
	}, ; 328
	%struct.TypeMapModuleEntry {
		i32 u0x02000352, ; uint32_t type_token_id
		i32 836; uint32_t java_map_index
	}, ; 329
	%struct.TypeMapModuleEntry {
		i32 u0x02000354, ; uint32_t type_token_id
		i32 93; uint32_t java_map_index
	}, ; 330
	%struct.TypeMapModuleEntry {
		i32 u0x02000355, ; uint32_t type_token_id
		i32 380; uint32_t java_map_index
	}, ; 331
	%struct.TypeMapModuleEntry {
		i32 u0x02000356, ; uint32_t type_token_id
		i32 80; uint32_t java_map_index
	}, ; 332
	%struct.TypeMapModuleEntry {
		i32 u0x02000357, ; uint32_t type_token_id
		i32 216; uint32_t java_map_index
	}, ; 333
	%struct.TypeMapModuleEntry {
		i32 u0x02000358, ; uint32_t type_token_id
		i32 437; uint32_t java_map_index
	}, ; 334
	%struct.TypeMapModuleEntry {
		i32 u0x02000359, ; uint32_t type_token_id
		i32 389; uint32_t java_map_index
	}, ; 335
	%struct.TypeMapModuleEntry {
		i32 u0x0200035a, ; uint32_t type_token_id
		i32 808; uint32_t java_map_index
	}, ; 336
	%struct.TypeMapModuleEntry {
		i32 u0x0200035b, ; uint32_t type_token_id
		i32 577; uint32_t java_map_index
	}, ; 337
	%struct.TypeMapModuleEntry {
		i32 u0x0200035c, ; uint32_t type_token_id
		i32 881; uint32_t java_map_index
	}, ; 338
	%struct.TypeMapModuleEntry {
		i32 u0x0200035d, ; uint32_t type_token_id
		i32 373; uint32_t java_map_index
	}, ; 339
	%struct.TypeMapModuleEntry {
		i32 u0x0200035e, ; uint32_t type_token_id
		i32 875; uint32_t java_map_index
	}, ; 340
	%struct.TypeMapModuleEntry {
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 476; uint32_t java_map_index
	}, ; 341
	%struct.TypeMapModuleEntry {
		i32 u0x02000360, ; uint32_t type_token_id
		i32 920; uint32_t java_map_index
	}, ; 342
	%struct.TypeMapModuleEntry {
		i32 u0x02000361, ; uint32_t type_token_id
		i32 175; uint32_t java_map_index
	}, ; 343
	%struct.TypeMapModuleEntry {
		i32 u0x02000362, ; uint32_t type_token_id
		i32 79; uint32_t java_map_index
	}, ; 344
	%struct.TypeMapModuleEntry {
		i32 u0x02000363, ; uint32_t type_token_id
		i32 1238; uint32_t java_map_index
	}, ; 345
	%struct.TypeMapModuleEntry {
		i32 u0x02000364, ; uint32_t type_token_id
		i32 671; uint32_t java_map_index
	}, ; 346
	%struct.TypeMapModuleEntry {
		i32 u0x02000365, ; uint32_t type_token_id
		i32 519; uint32_t java_map_index
	}, ; 347
	%struct.TypeMapModuleEntry {
		i32 u0x02000366, ; uint32_t type_token_id
		i32 1242; uint32_t java_map_index
	}, ; 348
	%struct.TypeMapModuleEntry {
		i32 u0x02000367, ; uint32_t type_token_id
		i32 768; uint32_t java_map_index
	}, ; 349
	%struct.TypeMapModuleEntry {
		i32 u0x02000368, ; uint32_t type_token_id
		i32 1064; uint32_t java_map_index
	}, ; 350
	%struct.TypeMapModuleEntry {
		i32 u0x0200036a, ; uint32_t type_token_id
		i32 1056; uint32_t java_map_index
	}, ; 351
	%struct.TypeMapModuleEntry {
		i32 u0x0200036b, ; uint32_t type_token_id
		i32 609; uint32_t java_map_index
	}, ; 352
	%struct.TypeMapModuleEntry {
		i32 u0x0200036c, ; uint32_t type_token_id
		i32 89; uint32_t java_map_index
	}, ; 353
	%struct.TypeMapModuleEntry {
		i32 u0x0200036e, ; uint32_t type_token_id
		i32 103; uint32_t java_map_index
	}, ; 354
	%struct.TypeMapModuleEntry {
		i32 u0x0200036f, ; uint32_t type_token_id
		i32 830; uint32_t java_map_index
	}, ; 355
	%struct.TypeMapModuleEntry {
		i32 u0x02000370, ; uint32_t type_token_id
		i32 1006; uint32_t java_map_index
	}, ; 356
	%struct.TypeMapModuleEntry {
		i32 u0x02000371, ; uint32_t type_token_id
		i32 670; uint32_t java_map_index
	}, ; 357
	%struct.TypeMapModuleEntry {
		i32 u0x02000372, ; uint32_t type_token_id
		i32 189; uint32_t java_map_index
	}, ; 358
	%struct.TypeMapModuleEntry {
		i32 u0x02000373, ; uint32_t type_token_id
		i32 467; uint32_t java_map_index
	}, ; 359
	%struct.TypeMapModuleEntry {
		i32 u0x02000375, ; uint32_t type_token_id
		i32 576; uint32_t java_map_index
	}, ; 360
	%struct.TypeMapModuleEntry {
		i32 u0x02000377, ; uint32_t type_token_id
		i32 110; uint32_t java_map_index
	}, ; 361
	%struct.TypeMapModuleEntry {
		i32 u0x02000378, ; uint32_t type_token_id
		i32 76; uint32_t java_map_index
	}, ; 362
	%struct.TypeMapModuleEntry {
		i32 u0x0200037a, ; uint32_t type_token_id
		i32 683; uint32_t java_map_index
	}, ; 363
	%struct.TypeMapModuleEntry {
		i32 u0x0200037c, ; uint32_t type_token_id
		i32 1094; uint32_t java_map_index
	}, ; 364
	%struct.TypeMapModuleEntry {
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 410; uint32_t java_map_index
	}, ; 365
	%struct.TypeMapModuleEntry {
		i32 u0x0200037e, ; uint32_t type_token_id
		i32 1079; uint32_t java_map_index
	}, ; 366
	%struct.TypeMapModuleEntry {
		i32 u0x0200037f, ; uint32_t type_token_id
		i32 1267; uint32_t java_map_index
	}, ; 367
	%struct.TypeMapModuleEntry {
		i32 u0x02000380, ; uint32_t type_token_id
		i32 520; uint32_t java_map_index
	}, ; 368
	%struct.TypeMapModuleEntry {
		i32 u0x02000383, ; uint32_t type_token_id
		i32 181; uint32_t java_map_index
	}, ; 369
	%struct.TypeMapModuleEntry {
		i32 u0x02000384, ; uint32_t type_token_id
		i32 401; uint32_t java_map_index
	}, ; 370
	%struct.TypeMapModuleEntry {
		i32 u0x02000385, ; uint32_t type_token_id
		i32 326; uint32_t java_map_index
	}, ; 371
	%struct.TypeMapModuleEntry {
		i32 u0x02000386, ; uint32_t type_token_id
		i32 1110; uint32_t java_map_index
	}, ; 372
	%struct.TypeMapModuleEntry {
		i32 u0x0200038a, ; uint32_t type_token_id
		i32 651; uint32_t java_map_index
	}, ; 373
	%struct.TypeMapModuleEntry {
		i32 u0x0200038b, ; uint32_t type_token_id
		i32 688; uint32_t java_map_index
	}, ; 374
	%struct.TypeMapModuleEntry {
		i32 u0x0200038c, ; uint32_t type_token_id
		i32 614; uint32_t java_map_index
	}, ; 375
	%struct.TypeMapModuleEntry {
		i32 u0x0200038d, ; uint32_t type_token_id
		i32 258; uint32_t java_map_index
	}, ; 376
	%struct.TypeMapModuleEntry {
		i32 u0x0200038f, ; uint32_t type_token_id
		i32 500; uint32_t java_map_index
	}, ; 377
	%struct.TypeMapModuleEntry {
		i32 u0x02000391, ; uint32_t type_token_id
		i32 781; uint32_t java_map_index
	}, ; 378
	%struct.TypeMapModuleEntry {
		i32 u0x02000392, ; uint32_t type_token_id
		i32 990; uint32_t java_map_index
	}, ; 379
	%struct.TypeMapModuleEntry {
		i32 u0x02000393, ; uint32_t type_token_id
		i32 259; uint32_t java_map_index
	}, ; 380
	%struct.TypeMapModuleEntry {
		i32 u0x02000394, ; uint32_t type_token_id
		i32 101; uint32_t java_map_index
	}, ; 381
	%struct.TypeMapModuleEntry {
		i32 u0x02000396, ; uint32_t type_token_id
		i32 1117; uint32_t java_map_index
	}, ; 382
	%struct.TypeMapModuleEntry {
		i32 u0x02000399, ; uint32_t type_token_id
		i32 479; uint32_t java_map_index
	}, ; 383
	%struct.TypeMapModuleEntry {
		i32 u0x0200039b, ; uint32_t type_token_id
		i32 61; uint32_t java_map_index
	}, ; 384
	%struct.TypeMapModuleEntry {
		i32 u0x0200039d, ; uint32_t type_token_id
		i32 1157; uint32_t java_map_index
	}, ; 385
	%struct.TypeMapModuleEntry {
		i32 u0x0200039e, ; uint32_t type_token_id
		i32 278; uint32_t java_map_index
	}, ; 386
	%struct.TypeMapModuleEntry {
		i32 u0x020003a1, ; uint32_t type_token_id
		i32 398; uint32_t java_map_index
	}, ; 387
	%struct.TypeMapModuleEntry {
		i32 u0x020003a2, ; uint32_t type_token_id
		i32 74; uint32_t java_map_index
	}, ; 388
	%struct.TypeMapModuleEntry {
		i32 u0x020003a4, ; uint32_t type_token_id
		i32 764; uint32_t java_map_index
	}, ; 389
	%struct.TypeMapModuleEntry {
		i32 u0x020003a5, ; uint32_t type_token_id
		i32 1127; uint32_t java_map_index
	}, ; 390
	%struct.TypeMapModuleEntry {
		i32 u0x020003a7, ; uint32_t type_token_id
		i32 1183; uint32_t java_map_index
	}, ; 391
	%struct.TypeMapModuleEntry {
		i32 u0x020003aa, ; uint32_t type_token_id
		i32 921; uint32_t java_map_index
	}, ; 392
	%struct.TypeMapModuleEntry {
		i32 u0x020003ac, ; uint32_t type_token_id
		i32 42; uint32_t java_map_index
	}, ; 393
	%struct.TypeMapModuleEntry {
		i32 u0x020003ad, ; uint32_t type_token_id
		i32 384; uint32_t java_map_index
	}, ; 394
	%struct.TypeMapModuleEntry {
		i32 u0x020003af, ; uint32_t type_token_id
		i32 185; uint32_t java_map_index
	}, ; 395
	%struct.TypeMapModuleEntry {
		i32 u0x020003b0, ; uint32_t type_token_id
		i32 255; uint32_t java_map_index
	}, ; 396
	%struct.TypeMapModuleEntry {
		i32 u0x020003b1, ; uint32_t type_token_id
		i32 282; uint32_t java_map_index
	}, ; 397
	%struct.TypeMapModuleEntry {
		i32 u0x020003b3, ; uint32_t type_token_id
		i32 1213; uint32_t java_map_index
	}, ; 398
	%struct.TypeMapModuleEntry {
		i32 u0x020003b5, ; uint32_t type_token_id
		i32 857; uint32_t java_map_index
	}, ; 399
	%struct.TypeMapModuleEntry {
		i32 u0x020003b9, ; uint32_t type_token_id
		i32 366; uint32_t java_map_index
	}, ; 400
	%struct.TypeMapModuleEntry {
		i32 u0x020003ba, ; uint32_t type_token_id
		i32 1193; uint32_t java_map_index
	}, ; 401
	%struct.TypeMapModuleEntry {
		i32 u0x020003bb, ; uint32_t type_token_id
		i32 172; uint32_t java_map_index
	}, ; 402
	%struct.TypeMapModuleEntry {
		i32 u0x020003bc, ; uint32_t type_token_id
		i32 942; uint32_t java_map_index
	}, ; 403
	%struct.TypeMapModuleEntry {
		i32 u0x020003bf, ; uint32_t type_token_id
		i32 256; uint32_t java_map_index
	}, ; 404
	%struct.TypeMapModuleEntry {
		i32 u0x020003c0, ; uint32_t type_token_id
		i32 416; uint32_t java_map_index
	}, ; 405
	%struct.TypeMapModuleEntry {
		i32 u0x020003c1, ; uint32_t type_token_id
		i32 30; uint32_t java_map_index
	}, ; 406
	%struct.TypeMapModuleEntry {
		i32 u0x020003c3, ; uint32_t type_token_id
		i32 783; uint32_t java_map_index
	}, ; 407
	%struct.TypeMapModuleEntry {
		i32 u0x020003c4, ; uint32_t type_token_id
		i32 722; uint32_t java_map_index
	}, ; 408
	%struct.TypeMapModuleEntry {
		i32 u0x020003c7, ; uint32_t type_token_id
		i32 1261; uint32_t java_map_index
	}, ; 409
	%struct.TypeMapModuleEntry {
		i32 u0x020003c9, ; uint32_t type_token_id
		i32 1179; uint32_t java_map_index
	}, ; 410
	%struct.TypeMapModuleEntry {
		i32 u0x020003cb, ; uint32_t type_token_id
		i32 140; uint32_t java_map_index
	}, ; 411
	%struct.TypeMapModuleEntry {
		i32 u0x020003cf, ; uint32_t type_token_id
		i32 796; uint32_t java_map_index
	}, ; 412
	%struct.TypeMapModuleEntry {
		i32 u0x020003d0, ; uint32_t type_token_id
		i32 1324; uint32_t java_map_index
	}, ; 413
	%struct.TypeMapModuleEntry {
		i32 u0x020003d1, ; uint32_t type_token_id
		i32 1047; uint32_t java_map_index
	}, ; 414
	%struct.TypeMapModuleEntry {
		i32 u0x020003d2, ; uint32_t type_token_id
		i32 448; uint32_t java_map_index
	}, ; 415
	%struct.TypeMapModuleEntry {
		i32 u0x020003d7, ; uint32_t type_token_id
		i32 466; uint32_t java_map_index
	}, ; 416
	%struct.TypeMapModuleEntry {
		i32 u0x020003d8, ; uint32_t type_token_id
		i32 159; uint32_t java_map_index
	}, ; 417
	%struct.TypeMapModuleEntry {
		i32 u0x020003d9, ; uint32_t type_token_id
		i32 1080; uint32_t java_map_index
	}, ; 418
	%struct.TypeMapModuleEntry {
		i32 u0x020003da, ; uint32_t type_token_id
		i32 511; uint32_t java_map_index
	}, ; 419
	%struct.TypeMapModuleEntry {
		i32 u0x020003db, ; uint32_t type_token_id
		i32 1045; uint32_t java_map_index
	}, ; 420
	%struct.TypeMapModuleEntry {
		i32 u0x020003dc, ; uint32_t type_token_id
		i32 581; uint32_t java_map_index
	}, ; 421
	%struct.TypeMapModuleEntry {
		i32 u0x020003de, ; uint32_t type_token_id
		i32 530; uint32_t java_map_index
	}, ; 422
	%struct.TypeMapModuleEntry {
		i32 u0x020003e0, ; uint32_t type_token_id
		i32 283; uint32_t java_map_index
	}, ; 423
	%struct.TypeMapModuleEntry {
		i32 u0x020003e2, ; uint32_t type_token_id
		i32 1073; uint32_t java_map_index
	}, ; 424
	%struct.TypeMapModuleEntry {
		i32 u0x020003e3, ; uint32_t type_token_id
		i32 757; uint32_t java_map_index
	}, ; 425
	%struct.TypeMapModuleEntry {
		i32 u0x020003ee, ; uint32_t type_token_id
		i32 217; uint32_t java_map_index
	}, ; 426
	%struct.TypeMapModuleEntry {
		i32 u0x020003ef, ; uint32_t type_token_id
		i32 712; uint32_t java_map_index
	}, ; 427
	%struct.TypeMapModuleEntry {
		i32 u0x020003f2, ; uint32_t type_token_id
		i32 564; uint32_t java_map_index
	}, ; 428
	%struct.TypeMapModuleEntry {
		i32 u0x020003f3, ; uint32_t type_token_id
		i32 488; uint32_t java_map_index
	}, ; 429
	%struct.TypeMapModuleEntry {
		i32 u0x020003f4, ; uint32_t type_token_id
		i32 1067; uint32_t java_map_index
	}, ; 430
	%struct.TypeMapModuleEntry {
		i32 u0x020003f6, ; uint32_t type_token_id
		i32 1119; uint32_t java_map_index
	}, ; 431
	%struct.TypeMapModuleEntry {
		i32 u0x020003f7, ; uint32_t type_token_id
		i32 948; uint32_t java_map_index
	}, ; 432
	%struct.TypeMapModuleEntry {
		i32 u0x020003f9, ; uint32_t type_token_id
		i32 157; uint32_t java_map_index
	}, ; 433
	%struct.TypeMapModuleEntry {
		i32 u0x020003fb, ; uint32_t type_token_id
		i32 53; uint32_t java_map_index
	}, ; 434
	%struct.TypeMapModuleEntry {
		i32 u0x020003fc, ; uint32_t type_token_id
		i32 230; uint32_t java_map_index
	}, ; 435
	%struct.TypeMapModuleEntry {
		i32 u0x020003fe, ; uint32_t type_token_id
		i32 370; uint32_t java_map_index
	}, ; 436
	%struct.TypeMapModuleEntry {
		i32 u0x02000400, ; uint32_t type_token_id
		i32 887; uint32_t java_map_index
	}, ; 437
	%struct.TypeMapModuleEntry {
		i32 u0x02000402, ; uint32_t type_token_id
		i32 32; uint32_t java_map_index
	}, ; 438
	%struct.TypeMapModuleEntry {
		i32 u0x02000403, ; uint32_t type_token_id
		i32 342; uint32_t java_map_index
	}, ; 439
	%struct.TypeMapModuleEntry {
		i32 u0x02000404, ; uint32_t type_token_id
		i32 819; uint32_t java_map_index
	}, ; 440
	%struct.TypeMapModuleEntry {
		i32 u0x02000405, ; uint32_t type_token_id
		i32 96; uint32_t java_map_index
	}, ; 441
	%struct.TypeMapModuleEntry {
		i32 u0x02000406, ; uint32_t type_token_id
		i32 863; uint32_t java_map_index
	}, ; 442
	%struct.TypeMapModuleEntry {
		i32 u0x02000408, ; uint32_t type_token_id
		i32 807; uint32_t java_map_index
	}, ; 443
	%struct.TypeMapModuleEntry {
		i32 u0x02000409, ; uint32_t type_token_id
		i32 536; uint32_t java_map_index
	}, ; 444
	%struct.TypeMapModuleEntry {
		i32 u0x0200040a, ; uint32_t type_token_id
		i32 1253; uint32_t java_map_index
	}, ; 445
	%struct.TypeMapModuleEntry {
		i32 u0x0200040b, ; uint32_t type_token_id
		i32 662; uint32_t java_map_index
	}, ; 446
	%struct.TypeMapModuleEntry {
		i32 u0x0200040c, ; uint32_t type_token_id
		i32 340; uint32_t java_map_index
	}, ; 447
	%struct.TypeMapModuleEntry {
		i32 u0x0200040e, ; uint32_t type_token_id
		i32 660; uint32_t java_map_index
	}, ; 448
	%struct.TypeMapModuleEntry {
		i32 u0x02000410, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 449
	%struct.TypeMapModuleEntry {
		i32 u0x02000412, ; uint32_t type_token_id
		i32 1325; uint32_t java_map_index
	}, ; 450
	%struct.TypeMapModuleEntry {
		i32 u0x02000414, ; uint32_t type_token_id
		i32 575; uint32_t java_map_index
	}, ; 451
	%struct.TypeMapModuleEntry {
		i32 u0x02000415, ; uint32_t type_token_id
		i32 1155; uint32_t java_map_index
	}, ; 452
	%struct.TypeMapModuleEntry {
		i32 u0x02000416, ; uint32_t type_token_id
		i32 1170; uint32_t java_map_index
	}, ; 453
	%struct.TypeMapModuleEntry {
		i32 u0x02000417, ; uint32_t type_token_id
		i32 1277; uint32_t java_map_index
	}, ; 454
	%struct.TypeMapModuleEntry {
		i32 u0x02000419, ; uint32_t type_token_id
		i32 108; uint32_t java_map_index
	}, ; 455
	%struct.TypeMapModuleEntry {
		i32 u0x0200041b, ; uint32_t type_token_id
		i32 636; uint32_t java_map_index
	}, ; 456
	%struct.TypeMapModuleEntry {
		i32 u0x0200041c, ; uint32_t type_token_id
		i32 102; uint32_t java_map_index
	}, ; 457
	%struct.TypeMapModuleEntry {
		i32 u0x0200041e, ; uint32_t type_token_id
		i32 867; uint32_t java_map_index
	}, ; 458
	%struct.TypeMapModuleEntry {
		i32 u0x02000420, ; uint32_t type_token_id
		i32 141; uint32_t java_map_index
	}, ; 459
	%struct.TypeMapModuleEntry {
		i32 u0x02000422, ; uint32_t type_token_id
		i32 931; uint32_t java_map_index
	}, ; 460
	%struct.TypeMapModuleEntry {
		i32 u0x02000424, ; uint32_t type_token_id
		i32 1149; uint32_t java_map_index
	}, ; 461
	%struct.TypeMapModuleEntry {
		i32 u0x02000426, ; uint32_t type_token_id
		i32 1214; uint32_t java_map_index
	}, ; 462
	%struct.TypeMapModuleEntry {
		i32 u0x02000428, ; uint32_t type_token_id
		i32 786; uint32_t java_map_index
	}, ; 463
	%struct.TypeMapModuleEntry {
		i32 u0x02000429, ; uint32_t type_token_id
		i32 789; uint32_t java_map_index
	}, ; 464
	%struct.TypeMapModuleEntry {
		i32 u0x0200042a, ; uint32_t type_token_id
		i32 1223; uint32_t java_map_index
	}, ; 465
	%struct.TypeMapModuleEntry {
		i32 u0x0200042b, ; uint32_t type_token_id
		i32 811; uint32_t java_map_index
	}, ; 466
	%struct.TypeMapModuleEntry {
		i32 u0x0200042c, ; uint32_t type_token_id
		i32 1232; uint32_t java_map_index
	}, ; 467
	%struct.TypeMapModuleEntry {
		i32 u0x0200042e, ; uint32_t type_token_id
		i32 700; uint32_t java_map_index
	}, ; 468
	%struct.TypeMapModuleEntry {
		i32 u0x02000430, ; uint32_t type_token_id
		i32 169; uint32_t java_map_index
	}, ; 469
	%struct.TypeMapModuleEntry {
		i32 u0x02000431, ; uint32_t type_token_id
		i32 517; uint32_t java_map_index
	}, ; 470
	%struct.TypeMapModuleEntry {
		i32 u0x02000432, ; uint32_t type_token_id
		i32 496; uint32_t java_map_index
	}, ; 471
	%struct.TypeMapModuleEntry {
		i32 u0x02000434, ; uint32_t type_token_id
		i32 856; uint32_t java_map_index
	}, ; 472
	%struct.TypeMapModuleEntry {
		i32 u0x02000436, ; uint32_t type_token_id
		i32 1227; uint32_t java_map_index
	}, ; 473
	%struct.TypeMapModuleEntry {
		i32 u0x02000437, ; uint32_t type_token_id
		i32 130; uint32_t java_map_index
	}, ; 474
	%struct.TypeMapModuleEntry {
		i32 u0x02000438, ; uint32_t type_token_id
		i32 1089; uint32_t java_map_index
	}, ; 475
	%struct.TypeMapModuleEntry {
		i32 u0x0200043a, ; uint32_t type_token_id
		i32 363; uint32_t java_map_index
	}, ; 476
	%struct.TypeMapModuleEntry {
		i32 u0x0200043c, ; uint32_t type_token_id
		i32 132; uint32_t java_map_index
	}, ; 477
	%struct.TypeMapModuleEntry {
		i32 u0x0200043d, ; uint32_t type_token_id
		i32 1284; uint32_t java_map_index
	}, ; 478
	%struct.TypeMapModuleEntry {
		i32 u0x0200043f, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 479
	%struct.TypeMapModuleEntry {
		i32 u0x02000444, ; uint32_t type_token_id
		i32 494; uint32_t java_map_index
	}, ; 480
	%struct.TypeMapModuleEntry {
		i32 u0x02000446, ; uint32_t type_token_id
		i32 1217; uint32_t java_map_index
	}, ; 481
	%struct.TypeMapModuleEntry {
		i32 u0x02000448, ; uint32_t type_token_id
		i32 579; uint32_t java_map_index
	}, ; 482
	%struct.TypeMapModuleEntry {
		i32 u0x0200044b, ; uint32_t type_token_id
		i32 10; uint32_t java_map_index
	}, ; 483
	%struct.TypeMapModuleEntry {
		i32 u0x0200044d, ; uint32_t type_token_id
		i32 589; uint32_t java_map_index
	}, ; 484
	%struct.TypeMapModuleEntry {
		i32 u0x0200044f, ; uint32_t type_token_id
		i32 740; uint32_t java_map_index
	}, ; 485
	%struct.TypeMapModuleEntry {
		i32 u0x02000451, ; uint32_t type_token_id
		i32 1021; uint32_t java_map_index
	}, ; 486
	%struct.TypeMapModuleEntry {
		i32 u0x02000453, ; uint32_t type_token_id
		i32 657; uint32_t java_map_index
	}, ; 487
	%struct.TypeMapModuleEntry {
		i32 u0x02000454, ; uint32_t type_token_id
		i32 37; uint32_t java_map_index
	}, ; 488
	%struct.TypeMapModuleEntry {
		i32 u0x02000456, ; uint32_t type_token_id
		i32 1139; uint32_t java_map_index
	}, ; 489
	%struct.TypeMapModuleEntry {
		i32 u0x02000458, ; uint32_t type_token_id
		i32 720; uint32_t java_map_index
	}, ; 490
	%struct.TypeMapModuleEntry {
		i32 u0x0200045a, ; uint32_t type_token_id
		i32 1162; uint32_t java_map_index
	}, ; 491
	%struct.TypeMapModuleEntry {
		i32 u0x0200045c, ; uint32_t type_token_id
		i32 47; uint32_t java_map_index
	}, ; 492
	%struct.TypeMapModuleEntry {
		i32 u0x0200045e, ; uint32_t type_token_id
		i32 801; uint32_t java_map_index
	}, ; 493
	%struct.TypeMapModuleEntry {
		i32 u0x02000460, ; uint32_t type_token_id
		i32 756; uint32_t java_map_index
	}, ; 494
	%struct.TypeMapModuleEntry {
		i32 u0x02000462, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	}, ; 495
	%struct.TypeMapModuleEntry {
		i32 u0x02000464, ; uint32_t type_token_id
		i32 1271; uint32_t java_map_index
	}, ; 496
	%struct.TypeMapModuleEntry {
		i32 u0x02000466, ; uint32_t type_token_id
		i32 1103; uint32_t java_map_index
	}, ; 497
	%struct.TypeMapModuleEntry {
		i32 u0x02000468, ; uint32_t type_token_id
		i32 1161; uint32_t java_map_index
	}, ; 498
	%struct.TypeMapModuleEntry {
		i32 u0x0200046a, ; uint32_t type_token_id
		i32 339; uint32_t java_map_index
	}, ; 499
	%struct.TypeMapModuleEntry {
		i32 u0x0200046b, ; uint32_t type_token_id
		i32 1034; uint32_t java_map_index
	}, ; 500
	%struct.TypeMapModuleEntry {
		i32 u0x0200046d, ; uint32_t type_token_id
		i32 525; uint32_t java_map_index
	}, ; 501
	%struct.TypeMapModuleEntry {
		i32 u0x0200046e, ; uint32_t type_token_id
		i32 260; uint32_t java_map_index
	}, ; 502
	%struct.TypeMapModuleEntry {
		i32 u0x0200046f, ; uint32_t type_token_id
		i32 11; uint32_t java_map_index
	}, ; 503
	%struct.TypeMapModuleEntry {
		i32 u0x02000470, ; uint32_t type_token_id
		i32 710; uint32_t java_map_index
	}, ; 504
	%struct.TypeMapModuleEntry {
		i32 u0x02000471, ; uint32_t type_token_id
		i32 403; uint32_t java_map_index
	}, ; 505
	%struct.TypeMapModuleEntry {
		i32 u0x02000472, ; uint32_t type_token_id
		i32 983; uint32_t java_map_index
	}, ; 506
	%struct.TypeMapModuleEntry {
		i32 u0x02000473, ; uint32_t type_token_id
		i32 1066; uint32_t java_map_index
	}, ; 507
	%struct.TypeMapModuleEntry {
		i32 u0x02000474, ; uint32_t type_token_id
		i32 905; uint32_t java_map_index
	}, ; 508
	%struct.TypeMapModuleEntry {
		i32 u0x02000475, ; uint32_t type_token_id
		i32 774; uint32_t java_map_index
	}, ; 509
	%struct.TypeMapModuleEntry {
		i32 u0x02000476, ; uint32_t type_token_id
		i32 687; uint32_t java_map_index
	}, ; 510
	%struct.TypeMapModuleEntry {
		i32 u0x02000477, ; uint32_t type_token_id
		i32 901; uint32_t java_map_index
	}, ; 511
	%struct.TypeMapModuleEntry {
		i32 u0x02000478, ; uint32_t type_token_id
		i32 1203; uint32_t java_map_index
	}, ; 512
	%struct.TypeMapModuleEntry {
		i32 u0x02000479, ; uint32_t type_token_id
		i32 978; uint32_t java_map_index
	}, ; 513
	%struct.TypeMapModuleEntry {
		i32 u0x0200047a, ; uint32_t type_token_id
		i32 1286; uint32_t java_map_index
	}, ; 514
	%struct.TypeMapModuleEntry {
		i32 u0x0200047b, ; uint32_t type_token_id
		i32 697; uint32_t java_map_index
	}, ; 515
	%struct.TypeMapModuleEntry {
		i32 u0x0200047c, ; uint32_t type_token_id
		i32 480; uint32_t java_map_index
	}, ; 516
	%struct.TypeMapModuleEntry {
		i32 u0x0200047d, ; uint32_t type_token_id
		i32 879; uint32_t java_map_index
	}, ; 517
	%struct.TypeMapModuleEntry {
		i32 u0x0200047f, ; uint32_t type_token_id
		i32 666; uint32_t java_map_index
	}, ; 518
	%struct.TypeMapModuleEntry {
		i32 u0x02000481, ; uint32_t type_token_id
		i32 750; uint32_t java_map_index
	}, ; 519
	%struct.TypeMapModuleEntry {
		i32 u0x02000482, ; uint32_t type_token_id
		i32 996; uint32_t java_map_index
	}, ; 520
	%struct.TypeMapModuleEntry {
		i32 u0x02000483, ; uint32_t type_token_id
		i32 748; uint32_t java_map_index
	}, ; 521
	%struct.TypeMapModuleEntry {
		i32 u0x02000484, ; uint32_t type_token_id
		i32 592; uint32_t java_map_index
	}, ; 522
	%struct.TypeMapModuleEntry {
		i32 u0x02000487, ; uint32_t type_token_id
		i32 405; uint32_t java_map_index
	}, ; 523
	%struct.TypeMapModuleEntry {
		i32 u0x02000488, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	}, ; 524
	%struct.TypeMapModuleEntry {
		i32 u0x0200048a, ; uint32_t type_token_id
		i32 1003; uint32_t java_map_index
	}, ; 525
	%struct.TypeMapModuleEntry {
		i32 u0x0200048c, ; uint32_t type_token_id
		i32 186; uint32_t java_map_index
	}, ; 526
	%struct.TypeMapModuleEntry {
		i32 u0x0200048d, ; uint32_t type_token_id
		i32 588; uint32_t java_map_index
	}, ; 527
	%struct.TypeMapModuleEntry {
		i32 u0x0200048f, ; uint32_t type_token_id
		i32 1014; uint32_t java_map_index
	}, ; 528
	%struct.TypeMapModuleEntry {
		i32 u0x02000493, ; uint32_t type_token_id
		i32 514; uint32_t java_map_index
	}, ; 529
	%struct.TypeMapModuleEntry {
		i32 u0x02000495, ; uint32_t type_token_id
		i32 885; uint32_t java_map_index
	}, ; 530
	%struct.TypeMapModuleEntry {
		i32 u0x02000496, ; uint32_t type_token_id
		i32 281; uint32_t java_map_index
	}, ; 531
	%struct.TypeMapModuleEntry {
		i32 u0x02000497, ; uint32_t type_token_id
		i32 1236; uint32_t java_map_index
	}, ; 532
	%struct.TypeMapModuleEntry {
		i32 u0x02000498, ; uint32_t type_token_id
		i32 1308; uint32_t java_map_index
	}, ; 533
	%struct.TypeMapModuleEntry {
		i32 u0x0200049a, ; uint32_t type_token_id
		i32 433; uint32_t java_map_index
	}, ; 534
	%struct.TypeMapModuleEntry {
		i32 u0x0200049b, ; uint32_t type_token_id
		i32 1140; uint32_t java_map_index
	}, ; 535
	%struct.TypeMapModuleEntry {
		i32 u0x0200049c, ; uint32_t type_token_id
		i32 816; uint32_t java_map_index
	}, ; 536
	%struct.TypeMapModuleEntry {
		i32 u0x0200049d, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 537
	%struct.TypeMapModuleEntry {
		i32 u0x0200049f, ; uint32_t type_token_id
		i32 763; uint32_t java_map_index
	}, ; 538
	%struct.TypeMapModuleEntry {
		i32 u0x020004a0, ; uint32_t type_token_id
		i32 246; uint32_t java_map_index
	}, ; 539
	%struct.TypeMapModuleEntry {
		i32 u0x020004a1, ; uint32_t type_token_id
		i32 558; uint32_t java_map_index
	}, ; 540
	%struct.TypeMapModuleEntry {
		i32 u0x020004a2, ; uint32_t type_token_id
		i32 1124; uint32_t java_map_index
	}, ; 541
	%struct.TypeMapModuleEntry {
		i32 u0x020004a3, ; uint32_t type_token_id
		i32 508; uint32_t java_map_index
	}, ; 542
	%struct.TypeMapModuleEntry {
		i32 u0x020004a4, ; uint32_t type_token_id
		i32 1239; uint32_t java_map_index
	}, ; 543
	%struct.TypeMapModuleEntry {
		i32 u0x020004b5, ; uint32_t type_token_id
		i32 600; uint32_t java_map_index
	} ; 544
], align 16

@module8_managed_to_java_duplicates = internal dso_local constant [233 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 923; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x020000ca, ; uint32_t type_token_id
		i32 245; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x020000cc, ; uint32_t type_token_id
		i32 849; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x020000ce, ; uint32_t type_token_id
		i32 279; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 1240; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 38; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 1091; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 395; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 1295; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 224; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 183; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 409; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 1216; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 709; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 844; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 1128; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 960; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000f1, ; uint32_t type_token_id
		i32 871; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000f4, ; uint32_t type_token_id
		i32 1096; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 851; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 106; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 1221; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000fc, ; uint32_t type_token_id
		i32 1330; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000fe, ; uint32_t type_token_id
		i32 429; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000100, ; uint32_t type_token_id
		i32 419; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000103, ; uint32_t type_token_id
		i32 261; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000107, ; uint32_t type_token_id
		i32 933; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000109, ; uint32_t type_token_id
		i32 1154; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200010d, ; uint32_t type_token_id
		i32 210; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200010f, ; uint32_t type_token_id
		i32 622; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000111, ; uint32_t type_token_id
		i32 430; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000115, ; uint32_t type_token_id
		i32 1141; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000118, ; uint32_t type_token_id
		i32 421; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x0200011a, ; uint32_t type_token_id
		i32 400; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x0200011d, ; uint32_t type_token_id
		i32 970; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000120, ; uint32_t type_token_id
		i32 1071; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000125, ; uint32_t type_token_id
		i32 242; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000127, ; uint32_t type_token_id
		i32 345; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200012a, ; uint32_t type_token_id
		i32 1009; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200012d, ; uint32_t type_token_id
		i32 0; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200012e, ; uint32_t type_token_id
		i32 936; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000131, ; uint32_t type_token_id
		i32 1313; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000135, ; uint32_t type_token_id
		i32 1173; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000137, ; uint32_t type_token_id
		i32 612; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000138, ; uint32_t type_token_id
		i32 229; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000142, ; uint32_t type_token_id
		i32 1326; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x0200014a, ; uint32_t type_token_id
		i32 236; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x0200014b, ; uint32_t type_token_id
		i32 229; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x0200014c, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x0200014d, ; uint32_t type_token_id
		i32 512; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000153, ; uint32_t type_token_id
		i32 1332; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000159, ; uint32_t type_token_id
		i32 1016; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200015e, ; uint32_t type_token_id
		i32 754; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000163, ; uint32_t type_token_id
		i32 52; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000165, ; uint32_t type_token_id
		i32 1151; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000167, ; uint32_t type_token_id
		i32 767; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000169, ; uint32_t type_token_id
		i32 87; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x0200016e, ; uint32_t type_token_id
		i32 804; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x02000170, ; uint32_t type_token_id
		i32 982; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200017c, ; uint32_t type_token_id
		i32 620; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x02000184, ; uint32_t type_token_id
		i32 167; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x02000190, ; uint32_t type_token_id
		i32 305; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x02000192, ; uint32_t type_token_id
		i32 75; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x02000195, ; uint32_t type_token_id
		i32 1245; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x02000198, ; uint32_t type_token_id
		i32 802; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x0200019c, ; uint32_t type_token_id
		i32 69; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x0200019e, ; uint32_t type_token_id
		i32 1169; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020001a1, ; uint32_t type_token_id
		i32 799; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020001a4, ; uint32_t type_token_id
		i32 735; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020001a7, ; uint32_t type_token_id
		i32 404; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020001a9, ; uint32_t type_token_id
		i32 866; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020001ad, ; uint32_t type_token_id
		i32 649; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020001b3, ; uint32_t type_token_id
		i32 84; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020001be, ; uint32_t type_token_id
		i32 21; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020001c0, ; uint32_t type_token_id
		i32 677; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020001c3, ; uint32_t type_token_id
		i32 691; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020001c5, ; uint32_t type_token_id
		i32 778; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020001c7, ; uint32_t type_token_id
		i32 241; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020001c9, ; uint32_t type_token_id
		i32 115; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020001d1, ; uint32_t type_token_id
		i32 1164; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x020001d4, ; uint32_t type_token_id
		i32 293; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020001d6, ; uint32_t type_token_id
		i32 265; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020001d8, ; uint32_t type_token_id
		i32 25; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020001da, ; uint32_t type_token_id
		i32 158; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020001dc, ; uint32_t type_token_id
		i32 330; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020001e1, ; uint32_t type_token_id
		i32 177; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 1309; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x020001f7, ; uint32_t type_token_id
		i32 415; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 390; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x020001fa, ; uint32_t type_token_id
		i32 173; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x020001fc, ; uint32_t type_token_id
		i32 788; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x020001fe, ; uint32_t type_token_id
		i32 1144; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000208, ; uint32_t type_token_id
		i32 127; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x0200020c, ; uint32_t type_token_id
		i32 344; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x02000210, ; uint32_t type_token_id
		i32 168; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000214, ; uint32_t type_token_id
		i32 388; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000216, ; uint32_t type_token_id
		i32 292; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000218, ; uint32_t type_token_id
		i32 826; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200021f, ; uint32_t type_token_id
		i32 839; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x02000224, ; uint32_t type_token_id
		i32 1037; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000227, ; uint32_t type_token_id
		i32 1182; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x02000229, ; uint32_t type_token_id
		i32 24; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x0200022d, ; uint32_t type_token_id
		i32 1246; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x0200022f, ; uint32_t type_token_id
		i32 371; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x02000233, ; uint32_t type_token_id
		i32 114; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x02000237, ; uint32_t type_token_id
		i32 341; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x02000239, ; uint32_t type_token_id
		i32 336; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x0200023d, ; uint32_t type_token_id
		i32 1190; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x02000256, ; uint32_t type_token_id
		i32 1199; uint32_t java_map_index
	}, ; 108
	%struct.TypeMapModuleEntry {
		i32 u0x02000259, ; uint32_t type_token_id
		i32 1175; uint32_t java_map_index
	}, ; 109
	%struct.TypeMapModuleEntry {
		i32 u0x0200025c, ; uint32_t type_token_id
		i32 606; uint32_t java_map_index
	}, ; 110
	%struct.TypeMapModuleEntry {
		i32 u0x0200025d, ; uint32_t type_token_id
		i32 731; uint32_t java_map_index
	}, ; 111
	%struct.TypeMapModuleEntry {
		i32 u0x02000260, ; uint32_t type_token_id
		i32 470; uint32_t java_map_index
	}, ; 112
	%struct.TypeMapModuleEntry {
		i32 u0x0200026e, ; uint32_t type_token_id
		i32 1293; uint32_t java_map_index
	}, ; 113
	%struct.TypeMapModuleEntry {
		i32 u0x02000270, ; uint32_t type_token_id
		i32 332; uint32_t java_map_index
	}, ; 114
	%struct.TypeMapModuleEntry {
		i32 u0x02000273, ; uint32_t type_token_id
		i32 249; uint32_t java_map_index
	}, ; 115
	%struct.TypeMapModuleEntry {
		i32 u0x02000275, ; uint32_t type_token_id
		i32 1138; uint32_t java_map_index
	}, ; 116
	%struct.TypeMapModuleEntry {
		i32 u0x02000278, ; uint32_t type_token_id
		i32 263; uint32_t java_map_index
	}, ; 117
	%struct.TypeMapModuleEntry {
		i32 u0x0200027a, ; uint32_t type_token_id
		i32 338; uint32_t java_map_index
	}, ; 118
	%struct.TypeMapModuleEntry {
		i32 u0x0200027c, ; uint32_t type_token_id
		i32 526; uint32_t java_map_index
	}, ; 119
	%struct.TypeMapModuleEntry {
		i32 u0x0200027f, ; uint32_t type_token_id
		i32 1051; uint32_t java_map_index
	}, ; 120
	%struct.TypeMapModuleEntry {
		i32 u0x02000282, ; uint32_t type_token_id
		i32 187; uint32_t java_map_index
	}, ; 121
	%struct.TypeMapModuleEntry {
		i32 u0x02000284, ; uint32_t type_token_id
		i32 995; uint32_t java_map_index
	}, ; 122
	%struct.TypeMapModuleEntry {
		i32 u0x02000286, ; uint32_t type_token_id
		i32 492; uint32_t java_map_index
	}, ; 123
	%struct.TypeMapModuleEntry {
		i32 u0x02000288, ; uint32_t type_token_id
		i32 385; uint32_t java_map_index
	}, ; 124
	%struct.TypeMapModuleEntry {
		i32 u0x0200028a, ; uint32_t type_token_id
		i32 1039; uint32_t java_map_index
	}, ; 125
	%struct.TypeMapModuleEntry {
		i32 u0x0200028c, ; uint32_t type_token_id
		i32 745; uint32_t java_map_index
	}, ; 126
	%struct.TypeMapModuleEntry {
		i32 u0x0200028e, ; uint32_t type_token_id
		i32 329; uint32_t java_map_index
	}, ; 127
	%struct.TypeMapModuleEntry {
		i32 u0x02000290, ; uint32_t type_token_id
		i32 997; uint32_t java_map_index
	}, ; 128
	%struct.TypeMapModuleEntry {
		i32 u0x02000292, ; uint32_t type_token_id
		i32 152; uint32_t java_map_index
	}, ; 129
	%struct.TypeMapModuleEntry {
		i32 u0x02000295, ; uint32_t type_token_id
		i32 135; uint32_t java_map_index
	}, ; 130
	%struct.TypeMapModuleEntry {
		i32 u0x02000296, ; uint32_t type_token_id
		i32 104; uint32_t java_map_index
	}, ; 131
	%struct.TypeMapModuleEntry {
		i32 u0x02000298, ; uint32_t type_token_id
		i32 452; uint32_t java_map_index
	}, ; 132
	%struct.TypeMapModuleEntry {
		i32 u0x0200029f, ; uint32_t type_token_id
		i32 287; uint32_t java_map_index
	}, ; 133
	%struct.TypeMapModuleEntry {
		i32 u0x020002a9, ; uint32_t type_token_id
		i32 40; uint32_t java_map_index
	}, ; 134
	%struct.TypeMapModuleEntry {
		i32 u0x020002ad, ; uint32_t type_token_id
		i32 603; uint32_t java_map_index
	}, ; 135
	%struct.TypeMapModuleEntry {
		i32 u0x020002bc, ; uint32_t type_token_id
		i32 66; uint32_t java_map_index
	}, ; 136
	%struct.TypeMapModuleEntry {
		i32 u0x020002c2, ; uint32_t type_token_id
		i32 672; uint32_t java_map_index
	}, ; 137
	%struct.TypeMapModuleEntry {
		i32 u0x020002c9, ; uint32_t type_token_id
		i32 333; uint32_t java_map_index
	}, ; 138
	%struct.TypeMapModuleEntry {
		i32 u0x020002cd, ; uint32_t type_token_id
		i32 1147; uint32_t java_map_index
	}, ; 139
	%struct.TypeMapModuleEntry {
		i32 u0x020002ce, ; uint32_t type_token_id
		i32 950; uint32_t java_map_index
	}, ; 140
	%struct.TypeMapModuleEntry {
		i32 u0x020002d4, ; uint32_t type_token_id
		i32 325; uint32_t java_map_index
	}, ; 141
	%struct.TypeMapModuleEntry {
		i32 u0x020002d8, ; uint32_t type_token_id
		i32 295; uint32_t java_map_index
	}, ; 142
	%struct.TypeMapModuleEntry {
		i32 u0x020002e0, ; uint32_t type_token_id
		i32 139; uint32_t java_map_index
	}, ; 143
	%struct.TypeMapModuleEntry {
		i32 u0x020002e4, ; uint32_t type_token_id
		i32 355; uint32_t java_map_index
	}, ; 144
	%struct.TypeMapModuleEntry {
		i32 u0x020002e7, ; uint32_t type_token_id
		i32 906; uint32_t java_map_index
	}, ; 145
	%struct.TypeMapModuleEntry {
		i32 u0x02000310, ; uint32_t type_token_id
		i32 1035; uint32_t java_map_index
	}, ; 146
	%struct.TypeMapModuleEntry {
		i32 u0x02000316, ; uint32_t type_token_id
		i32 71; uint32_t java_map_index
	}, ; 147
	%struct.TypeMapModuleEntry {
		i32 u0x0200031b, ; uint32_t type_token_id
		i32 643; uint32_t java_map_index
	}, ; 148
	%struct.TypeMapModuleEntry {
		i32 u0x0200031f, ; uint32_t type_token_id
		i32 1297; uint32_t java_map_index
	}, ; 149
	%struct.TypeMapModuleEntry {
		i32 u0x02000336, ; uint32_t type_token_id
		i32 402; uint32_t java_map_index
	}, ; 150
	%struct.TypeMapModuleEntry {
		i32 u0x0200036d, ; uint32_t type_token_id
		i32 89; uint32_t java_map_index
	}, ; 151
	%struct.TypeMapModuleEntry {
		i32 u0x02000374, ; uint32_t type_token_id
		i32 609; uint32_t java_map_index
	}, ; 152
	%struct.TypeMapModuleEntry {
		i32 u0x02000376, ; uint32_t type_token_id
		i32 576; uint32_t java_map_index
	}, ; 153
	%struct.TypeMapModuleEntry {
		i32 u0x0200037b, ; uint32_t type_token_id
		i32 683; uint32_t java_map_index
	}, ; 154
	%struct.TypeMapModuleEntry {
		i32 u0x02000381, ; uint32_t type_token_id
		i32 520; uint32_t java_map_index
	}, ; 155
	%struct.TypeMapModuleEntry {
		i32 u0x02000387, ; uint32_t type_token_id
		i32 1110; uint32_t java_map_index
	}, ; 156
	%struct.TypeMapModuleEntry {
		i32 u0x02000390, ; uint32_t type_token_id
		i32 500; uint32_t java_map_index
	}, ; 157
	%struct.TypeMapModuleEntry {
		i32 u0x02000395, ; uint32_t type_token_id
		i32 651; uint32_t java_map_index
	}, ; 158
	%struct.TypeMapModuleEntry {
		i32 u0x02000397, ; uint32_t type_token_id
		i32 1117; uint32_t java_map_index
	}, ; 159
	%struct.TypeMapModuleEntry {
		i32 u0x02000398, ; uint32_t type_token_id
		i32 614; uint32_t java_map_index
	}, ; 160
	%struct.TypeMapModuleEntry {
		i32 u0x0200039c, ; uint32_t type_token_id
		i32 61; uint32_t java_map_index
	}, ; 161
	%struct.TypeMapModuleEntry {
		i32 u0x0200039f, ; uint32_t type_token_id
		i32 278; uint32_t java_map_index
	}, ; 162
	%struct.TypeMapModuleEntry {
		i32 u0x020003a3, ; uint32_t type_token_id
		i32 74; uint32_t java_map_index
	}, ; 163
	%struct.TypeMapModuleEntry {
		i32 u0x020003a6, ; uint32_t type_token_id
		i32 1127; uint32_t java_map_index
	}, ; 164
	%struct.TypeMapModuleEntry {
		i32 u0x020003a8, ; uint32_t type_token_id
		i32 1183; uint32_t java_map_index
	}, ; 165
	%struct.TypeMapModuleEntry {
		i32 u0x020003ab, ; uint32_t type_token_id
		i32 921; uint32_t java_map_index
	}, ; 166
	%struct.TypeMapModuleEntry {
		i32 u0x020003ae, ; uint32_t type_token_id
		i32 384; uint32_t java_map_index
	}, ; 167
	%struct.TypeMapModuleEntry {
		i32 u0x020003b2, ; uint32_t type_token_id
		i32 282; uint32_t java_map_index
	}, ; 168
	%struct.TypeMapModuleEntry {
		i32 u0x020003b4, ; uint32_t type_token_id
		i32 1213; uint32_t java_map_index
	}, ; 169
	%struct.TypeMapModuleEntry {
		i32 u0x020003b6, ; uint32_t type_token_id
		i32 857; uint32_t java_map_index
	}, ; 170
	%struct.TypeMapModuleEntry {
		i32 u0x020003bd, ; uint32_t type_token_id
		i32 366; uint32_t java_map_index
	}, ; 171
	%struct.TypeMapModuleEntry {
		i32 u0x020003cc, ; uint32_t type_token_id
		i32 783; uint32_t java_map_index
	}, ; 172
	%struct.TypeMapModuleEntry {
		i32 u0x020003dd, ; uint32_t type_token_id
		i32 581; uint32_t java_map_index
	}, ; 173
	%struct.TypeMapModuleEntry {
		i32 u0x020003e1, ; uint32_t type_token_id
		i32 283; uint32_t java_map_index
	}, ; 174
	%struct.TypeMapModuleEntry {
		i32 u0x020003f0, ; uint32_t type_token_id
		i32 712; uint32_t java_map_index
	}, ; 175
	%struct.TypeMapModuleEntry {
		i32 u0x020003f8, ; uint32_t type_token_id
		i32 948; uint32_t java_map_index
	}, ; 176
	%struct.TypeMapModuleEntry {
		i32 u0x020003fa, ; uint32_t type_token_id
		i32 157; uint32_t java_map_index
	}, ; 177
	%struct.TypeMapModuleEntry {
		i32 u0x020003fd, ; uint32_t type_token_id
		i32 230; uint32_t java_map_index
	}, ; 178
	%struct.TypeMapModuleEntry {
		i32 u0x02000401, ; uint32_t type_token_id
		i32 887; uint32_t java_map_index
	}, ; 179
	%struct.TypeMapModuleEntry {
		i32 u0x02000407, ; uint32_t type_token_id
		i32 863; uint32_t java_map_index
	}, ; 180
	%struct.TypeMapModuleEntry {
		i32 u0x0200040d, ; uint32_t type_token_id
		i32 340; uint32_t java_map_index
	}, ; 181
	%struct.TypeMapModuleEntry {
		i32 u0x0200040f, ; uint32_t type_token_id
		i32 660; uint32_t java_map_index
	}, ; 182
	%struct.TypeMapModuleEntry {
		i32 u0x02000411, ; uint32_t type_token_id
		i32 270; uint32_t java_map_index
	}, ; 183
	%struct.TypeMapModuleEntry {
		i32 u0x02000413, ; uint32_t type_token_id
		i32 1325; uint32_t java_map_index
	}, ; 184
	%struct.TypeMapModuleEntry {
		i32 u0x02000418, ; uint32_t type_token_id
		i32 1277; uint32_t java_map_index
	}, ; 185
	%struct.TypeMapModuleEntry {
		i32 u0x0200041a, ; uint32_t type_token_id
		i32 108; uint32_t java_map_index
	}, ; 186
	%struct.TypeMapModuleEntry {
		i32 u0x0200041d, ; uint32_t type_token_id
		i32 102; uint32_t java_map_index
	}, ; 187
	%struct.TypeMapModuleEntry {
		i32 u0x0200041f, ; uint32_t type_token_id
		i32 867; uint32_t java_map_index
	}, ; 188
	%struct.TypeMapModuleEntry {
		i32 u0x02000421, ; uint32_t type_token_id
		i32 141; uint32_t java_map_index
	}, ; 189
	%struct.TypeMapModuleEntry {
		i32 u0x02000423, ; uint32_t type_token_id
		i32 931; uint32_t java_map_index
	}, ; 190
	%struct.TypeMapModuleEntry {
		i32 u0x02000425, ; uint32_t type_token_id
		i32 1149; uint32_t java_map_index
	}, ; 191
	%struct.TypeMapModuleEntry {
		i32 u0x02000427, ; uint32_t type_token_id
		i32 1214; uint32_t java_map_index
	}, ; 192
	%struct.TypeMapModuleEntry {
		i32 u0x0200042d, ; uint32_t type_token_id
		i32 1232; uint32_t java_map_index
	}, ; 193
	%struct.TypeMapModuleEntry {
		i32 u0x0200042f, ; uint32_t type_token_id
		i32 700; uint32_t java_map_index
	}, ; 194
	%struct.TypeMapModuleEntry {
		i32 u0x02000433, ; uint32_t type_token_id
		i32 496; uint32_t java_map_index
	}, ; 195
	%struct.TypeMapModuleEntry {
		i32 u0x02000435, ; uint32_t type_token_id
		i32 856; uint32_t java_map_index
	}, ; 196
	%struct.TypeMapModuleEntry {
		i32 u0x02000439, ; uint32_t type_token_id
		i32 1089; uint32_t java_map_index
	}, ; 197
	%struct.TypeMapModuleEntry {
		i32 u0x0200043b, ; uint32_t type_token_id
		i32 363; uint32_t java_map_index
	}, ; 198
	%struct.TypeMapModuleEntry {
		i32 u0x0200043e, ; uint32_t type_token_id
		i32 1284; uint32_t java_map_index
	}, ; 199
	%struct.TypeMapModuleEntry {
		i32 u0x02000440, ; uint32_t type_token_id
		i32 162; uint32_t java_map_index
	}, ; 200
	%struct.TypeMapModuleEntry {
		i32 u0x02000441, ; uint32_t type_token_id
		i32 1297; uint32_t java_map_index
	}, ; 201
	%struct.TypeMapModuleEntry {
		i32 u0x02000442, ; uint32_t type_token_id
		i32 1035; uint32_t java_map_index
	}, ; 202
	%struct.TypeMapModuleEntry {
		i32 u0x02000443, ; uint32_t type_token_id
		i32 1035; uint32_t java_map_index
	}, ; 203
	%struct.TypeMapModuleEntry {
		i32 u0x02000445, ; uint32_t type_token_id
		i32 494; uint32_t java_map_index
	}, ; 204
	%struct.TypeMapModuleEntry {
		i32 u0x02000447, ; uint32_t type_token_id
		i32 1217; uint32_t java_map_index
	}, ; 205
	%struct.TypeMapModuleEntry {
		i32 u0x02000449, ; uint32_t type_token_id
		i32 579; uint32_t java_map_index
	}, ; 206
	%struct.TypeMapModuleEntry {
		i32 u0x0200044a, ; uint32_t type_token_id
		i32 132; uint32_t java_map_index
	}, ; 207
	%struct.TypeMapModuleEntry {
		i32 u0x0200044c, ; uint32_t type_token_id
		i32 10; uint32_t java_map_index
	}, ; 208
	%struct.TypeMapModuleEntry {
		i32 u0x0200044e, ; uint32_t type_token_id
		i32 589; uint32_t java_map_index
	}, ; 209
	%struct.TypeMapModuleEntry {
		i32 u0x02000450, ; uint32_t type_token_id
		i32 740; uint32_t java_map_index
	}, ; 210
	%struct.TypeMapModuleEntry {
		i32 u0x02000452, ; uint32_t type_token_id
		i32 1021; uint32_t java_map_index
	}, ; 211
	%struct.TypeMapModuleEntry {
		i32 u0x02000457, ; uint32_t type_token_id
		i32 1139; uint32_t java_map_index
	}, ; 212
	%struct.TypeMapModuleEntry {
		i32 u0x02000459, ; uint32_t type_token_id
		i32 720; uint32_t java_map_index
	}, ; 213
	%struct.TypeMapModuleEntry {
		i32 u0x0200045b, ; uint32_t type_token_id
		i32 1162; uint32_t java_map_index
	}, ; 214
	%struct.TypeMapModuleEntry {
		i32 u0x0200045d, ; uint32_t type_token_id
		i32 47; uint32_t java_map_index
	}, ; 215
	%struct.TypeMapModuleEntry {
		i32 u0x0200045f, ; uint32_t type_token_id
		i32 801; uint32_t java_map_index
	}, ; 216
	%struct.TypeMapModuleEntry {
		i32 u0x02000461, ; uint32_t type_token_id
		i32 756; uint32_t java_map_index
	}, ; 217
	%struct.TypeMapModuleEntry {
		i32 u0x02000463, ; uint32_t type_token_id
		i32 180; uint32_t java_map_index
	}, ; 218
	%struct.TypeMapModuleEntry {
		i32 u0x02000465, ; uint32_t type_token_id
		i32 1271; uint32_t java_map_index
	}, ; 219
	%struct.TypeMapModuleEntry {
		i32 u0x02000467, ; uint32_t type_token_id
		i32 1103; uint32_t java_map_index
	}, ; 220
	%struct.TypeMapModuleEntry {
		i32 u0x02000469, ; uint32_t type_token_id
		i32 1161; uint32_t java_map_index
	}, ; 221
	%struct.TypeMapModuleEntry {
		i32 u0x0200046c, ; uint32_t type_token_id
		i32 339; uint32_t java_map_index
	}, ; 222
	%struct.TypeMapModuleEntry {
		i32 u0x02000486, ; uint32_t type_token_id
		i32 592; uint32_t java_map_index
	}, ; 223
	%struct.TypeMapModuleEntry {
		i32 u0x02000489, ; uint32_t type_token_id
		i32 286; uint32_t java_map_index
	}, ; 224
	%struct.TypeMapModuleEntry {
		i32 u0x0200048b, ; uint32_t type_token_id
		i32 1003; uint32_t java_map_index
	}, ; 225
	%struct.TypeMapModuleEntry {
		i32 u0x0200048e, ; uint32_t type_token_id
		i32 588; uint32_t java_map_index
	}, ; 226
	%struct.TypeMapModuleEntry {
		i32 u0x02000490, ; uint32_t type_token_id
		i32 1014; uint32_t java_map_index
	}, ; 227
	%struct.TypeMapModuleEntry {
		i32 u0x02000491, ; uint32_t type_token_id
		i32 687; uint32_t java_map_index
	}, ; 228
	%struct.TypeMapModuleEntry {
		i32 u0x02000494, ; uint32_t type_token_id
		i32 514; uint32_t java_map_index
	}, ; 229
	%struct.TypeMapModuleEntry {
		i32 u0x02000499, ; uint32_t type_token_id
		i32 1308; uint32_t java_map_index
	}, ; 230
	%struct.TypeMapModuleEntry {
		i32 u0x0200049e, ; uint32_t type_token_id
		i32 427; uint32_t java_map_index
	}, ; 231
	%struct.TypeMapModuleEntry {
		i32 u0x020004a5, ; uint32_t type_token_id
		i32 1239; uint32_t java_map_index
	} ; 232
], align 16

@module9_managed_to_java = internal dso_local constant [31 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 741; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 873; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 695; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 717; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 1202; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 1321; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 746; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 877; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 784; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000061, ; uint32_t type_token_id
		i32 1279; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 903; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 503; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 1095; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000065, ; uint32_t type_token_id
		i32 82; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 1224; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 45; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 955; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 1282; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 966; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 638; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 1156; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 553; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 1038; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 535; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 981; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 747; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 179; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 962; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 320; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 610; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 999; uint32_t java_map_index
	} ; 30
], align 16

@module9_managed_to_java_duplicates = internal dso_local constant [8 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 695; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 1321; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 784; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 955; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 1282; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 1156; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 553; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 981; uint32_t java_map_index
	} ; 7
], align 16

@module10_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 1015; uint32_t java_map_index
	} ; 0
], align 4

@module11_managed_to_java = internal dso_local constant [9 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 617; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 912; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 356; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 144; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 713; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 972; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 1201; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 860; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 755; uint32_t java_map_index
	} ; 8
], align 16

@module12_managed_to_java = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 350; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 669; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 449; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 1123; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 930; uint32_t java_map_index
	} ; 4
], align 16

@module12_managed_to_java_duplicates = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 669; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 449; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 930; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 1123; uint32_t java_map_index
	} ; 3
], align 16

@module13_managed_to_java = internal dso_local constant [3 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 161; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 27; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 1188; uint32_t java_map_index
	} ; 2
], align 16

@module13_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 161; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 27; uint32_t java_map_index
	} ; 1
], align 16

@module14_managed_to_java = internal dso_local constant [6 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 917; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 154; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 379; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 17; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 976; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 540; uint32_t java_map_index
	} ; 5
], align 16

@module14_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 154; uint32_t java_map_index
	} ; 0
], align 4

@module15_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 495; uint32_t java_map_index
	} ; 0
], align 4

@module15_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 495; uint32_t java_map_index
	} ; 0
], align 4

@module16_managed_to_java = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 311; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 647; uint32_t java_map_index
	} ; 1
], align 16

@module17_managed_to_java = internal dso_local constant [71 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 1076; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 838; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000041, ; uint32_t type_token_id
		i32 715; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 729; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000043, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 294; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000046, ; uint32_t type_token_id
		i32 112; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000047, ; uint32_t type_token_id
		i32 1118; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 1327; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 582; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 188; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 134; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 667; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 368; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 627; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 425; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 975; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000053, ; uint32_t type_token_id
		i32 1312; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 268; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 769; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 300; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 399; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 772; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 1281; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 507; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 907; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 567; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 692; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 676; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 94; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 586; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 738; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 1294; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 587; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 376; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 1287; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 41; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 1262; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 602; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 937; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 822; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 469; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 1248; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 812; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 498; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 1187; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 641; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 616; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 1263; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 552; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 176; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 583; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 197; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 274; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 663; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 171; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 680; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 3; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 77; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 1283; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 367; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 973; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 1105; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 271; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 518; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 985; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 1273; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 915; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 531; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 898; uint32_t java_map_index
	} ; 70
], align 16

@module17_managed_to_java_duplicates = internal dso_local constant [22 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 1076; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 838; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 267; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 425; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 627; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 268; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 507; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 567; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 1281; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 586; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 738; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 1294; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 587; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 376; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 1287; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 41; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 447; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 469; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 1263; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 663; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 1273; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 915; uint32_t java_map_index
	} ; 21
], align 16

@module18_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 878; uint32_t java_map_index
	} ; 0
], align 4

@module19_managed_to_java = internal dso_local constant [55 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 1129; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 897; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 1264; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 1233; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 1107; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 842; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000043, ; uint32_t type_token_id
		i32 1137; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 1010; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 1255; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000046, ; uint32_t type_token_id
		i32 1030; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000047, ; uint32_t type_token_id
		i32 33; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 453; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 248; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 1303; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 831; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 1176; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 450; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 619; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 827; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 652; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 22; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 509; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 1062; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 120; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 673; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 1026; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 556; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 477; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 845; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 591; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 440; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 1207; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 884; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 555; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 637; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 1272; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 111; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 446; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 853; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 711; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 194; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 914; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 650; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 902; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 1150; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 1177; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 347; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 1081; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 726; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 374; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 150; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 833; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 358; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 36; uint32_t java_map_index
	} ; 54
], align 16

@module19_managed_to_java_duplicates = internal dso_local constant [19 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 266; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 1303; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 652; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 509; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 120; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 637; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 111; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 446; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 853; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 884; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 194; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 650; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 1150; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 347; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 1177; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 726; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 374; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 150; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 833; uint32_t java_map_index
	} ; 18
], align 16

@module20_managed_to_java = internal dso_local constant [100 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 442; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 749; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 943; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 1265; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 291; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 753; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 1289; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000188, ; uint32_t type_token_id
		i32 1057; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200018a, ; uint32_t type_token_id
		i32 1230; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200018c, ; uint32_t type_token_id
		i32 655; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200018e, ; uint32_t type_token_id
		i32 1121; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200018f, ; uint32_t type_token_id
		i32 486; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000190, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000192, ; uint32_t type_token_id
		i32 1013; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000193, ; uint32_t type_token_id
		i32 1097; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000195, ; uint32_t type_token_id
		i32 298; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000196, ; uint32_t type_token_id
		i32 435; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000197, ; uint32_t type_token_id
		i32 1301; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000198, ; uint32_t type_token_id
		i32 1114; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000199, ; uint32_t type_token_id
		i32 1167; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200019a, ; uint32_t type_token_id
		i32 809; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200019b, ; uint32_t type_token_id
		i32 759; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200019c, ; uint32_t type_token_id
		i32 952; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x0200019e, ; uint32_t type_token_id
		i32 945; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020001a3, ; uint32_t type_token_id
		i32 205; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 621; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 590; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020001b7, ; uint32_t type_token_id
		i32 870; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 730; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 309; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020001d1, ; uint32_t type_token_id
		i32 165; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 793; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020001d4, ; uint32_t type_token_id
		i32 280; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020001d5, ; uint32_t type_token_id
		i32 770; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020001d6, ; uint32_t type_token_id
		i32 35; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x020001d7, ; uint32_t type_token_id
		i32 14; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x020001d8, ; uint32_t type_token_id
		i32 264; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 457; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x020001da, ; uint32_t type_token_id
		i32 1002; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x020001db, ; uint32_t type_token_id
		i32 202; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x020001dc, ; uint32_t type_token_id
		i32 815; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x020001dd, ; uint32_t type_token_id
		i32 702; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020001df, ; uint32_t type_token_id
		i32 787; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020001e0, ; uint32_t type_token_id
		i32 215; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020001e1, ; uint32_t type_token_id
		i32 524; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020001e2, ; uint32_t type_token_id
		i32 369; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 707; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 98; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 674; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020001e6, ; uint32_t type_token_id
		i32 29; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020001e7, ; uint32_t type_token_id
		i32 223; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 891; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020001e9, ; uint32_t type_token_id
		i32 361; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 927; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020001eb, ; uint32_t type_token_id
		i32 684; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020001ec, ; uint32_t type_token_id
		i32 1007; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020001ed, ; uint32_t type_token_id
		i32 306; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020001ef, ; uint32_t type_token_id
		i32 51; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 1074; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 1323; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 1270; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020001f5, ; uint32_t type_token_id
		i32 315; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020001f6, ; uint32_t type_token_id
		i32 714; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020001f7, ; uint32_t type_token_id
		i32 656; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 439; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020001f9, ; uint32_t type_token_id
		i32 95; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 580; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 698; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x02000200, ; uint32_t type_token_id
		i32 1055; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x02000202, ; uint32_t type_token_id
		i32 538; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x02000203, ; uint32_t type_token_id
		i32 1302; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x02000205, ; uint32_t type_token_id
		i32 26; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x02000209, ; uint32_t type_token_id
		i32 598; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x0200020b, ; uint32_t type_token_id
		i32 490; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x0200020d, ; uint32_t type_token_id
		i32 559; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x0200020e, ; uint32_t type_token_id
		i32 510; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x02000210, ; uint32_t type_token_id
		i32 55; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x02000213, ; uint32_t type_token_id
		i32 889; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x02000216, ; uint32_t type_token_id
		i32 910; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x02000227, ; uint32_t type_token_id
		i32 534; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x02000229, ; uint32_t type_token_id
		i32 201; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 285; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x02000244, ; uint32_t type_token_id
		i32 1153; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x02000245, ; uint32_t type_token_id
		i32 554; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 28; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020002f0, ; uint32_t type_token_id
		i32 90; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x020002fa, ; uint32_t type_token_id
		i32 699; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x020002fb, ; uint32_t type_token_id
		i32 894; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x02000307, ; uint32_t type_token_id
		i32 204; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x0200030f, ; uint32_t type_token_id
		i32 105; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 1020; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000365, ; uint32_t type_token_id
		i32 743; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000372, ; uint32_t type_token_id
		i32 737; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x02000379, ; uint32_t type_token_id
		i32 1132; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x0200037a, ; uint32_t type_token_id
		i32 1320; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 678; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000387, ; uint32_t type_token_id
		i32 459; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x02000388, ; uint32_t type_token_id
		i32 527; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x0200038f, ; uint32_t type_token_id
		i32 100; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x020003d3, ; uint32_t type_token_id
		i32 858; uint32_t java_map_index
	} ; 99
], align 16

@module20_managed_to_java_duplicates = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000189, ; uint32_t type_token_id
		i32 1057; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200018b, ; uint32_t type_token_id
		i32 1230; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200018d, ; uint32_t type_token_id
		i32 655; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000191, ; uint32_t type_token_id
		i32 364; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000194, ; uint32_t type_token_id
		i32 1097; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200019d, ; uint32_t type_token_id
		i32 952; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200019f, ; uint32_t type_token_id
		i32 945; uint32_t java_map_index
	} ; 6
], align 16

@module21_managed_to_java = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 348; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 868; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 1218; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 484; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 1178; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 122; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 658; uint32_t java_map_index
	} ; 6
], align 16

@module21_managed_to_java_duplicates = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 348; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 1218; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 1178; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 658; uint32_t java_map_index
	} ; 3
], align 16

@module22_managed_to_java = internal dso_local constant [3 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 463; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 1243; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 874; uint32_t java_map_index
	} ; 2
], align 16

@module22_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 1243; uint32_t java_map_index
	} ; 0
], align 4

@module23_managed_to_java = internal dso_local constant [99 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 431; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 192; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 91; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 12; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 521; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 497; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 940; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 164; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 850; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000053, ; uint32_t type_token_id
		i32 896; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 984; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 899; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 1219; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 262; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 257; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 716; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 1306; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 890; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 1102; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 565; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 1061; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000061, ; uint32_t type_token_id
		i32 776; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 529; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 178; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 1054; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000065, ; uint32_t type_token_id
		i32 365; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 67; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 443; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 1328; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 1252; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 596; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 719; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 1319; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 184; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 988; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 829; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 434; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 926; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 392; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 461; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 1163; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 675; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 893; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 413; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 1031; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 1184; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 1331; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 1304; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 428; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 1194; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 1266; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 393; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 8; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 1189; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 1120; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 872; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 721; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 1; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 959; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 397; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 762; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 153; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020000b0, ; uint32_t type_token_id
		i32 1085; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 1196; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020000b4, ; uint32_t type_token_id
		i32 682; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 5; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020000bd, ; uint32_t type_token_id
		i32 359; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020000be, ; uint32_t type_token_id
		i32 237; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020000bf, ; uint32_t type_token_id
		i32 81; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020000c0, ; uint32_t type_token_id
		i32 499; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 1181; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020000c6, ; uint32_t type_token_id
		i32 1275; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 504; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 199; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020000d1, ; uint32_t type_token_id
		i32 9; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020000d3, ; uint32_t type_token_id
		i32 765; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 354; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 998; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 639; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 2; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x020000d9, ; uint32_t type_token_id
		i32 1125; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020000db, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 1260; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020000de, ; uint32_t type_token_id
		i32 994; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 543; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 708; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 43; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 800; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 156; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 1012; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x020000e8, ; uint32_t type_token_id
		i32 1143; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 1278; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x020000ec, ; uint32_t type_token_id
		i32 957; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 1234; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 20; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 539; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 1204; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 83; uint32_t java_map_index
	} ; 98
], align 16

@module23_managed_to_java_duplicates = internal dso_local constant [35 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 12; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 164; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 1219; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 890; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 67; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 596; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 719; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 1319; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 829; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 926; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 461; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 893; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 1184; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 1194; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 393; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 1189; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 1120; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 428; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 1; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x020000af, ; uint32_t type_token_id
		i32 153; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x020000b1, ; uint32_t type_token_id
		i32 1085; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x020000b5, ; uint32_t type_token_id
		i32 682; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x020000c1, ; uint32_t type_token_id
		i32 499; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 1275; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x020000d2, ; uint32_t type_token_id
		i32 9; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x020000d4, ; uint32_t type_token_id
		i32 765; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x020000da, ; uint32_t type_token_id
		i32 1125; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x020000dc, ; uint32_t type_token_id
		i32 73; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x020000df, ; uint32_t type_token_id
		i32 994; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x020000e3, ; uint32_t type_token_id
		i32 43; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x020000e6, ; uint32_t type_token_id
		i32 156; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 1143; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x020000ed, ; uint32_t type_token_id
		i32 957; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 70; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x020000f9, ; uint32_t type_token_id
		i32 539; uint32_t java_map_index
	} ; 34
], align 16

@module24_managed_to_java = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 1315; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 269; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 814; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 107; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 276; uint32_t java_map_index
	} ; 4
], align 16

@module25_managed_to_java = internal dso_local constant [12 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 78; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 1274; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 1111; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 791; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 732; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 1075; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 1152; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 473; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 818; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000041, ; uint32_t type_token_id
		i32 253; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000042, ; uint32_t type_token_id
		i32 549; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000043, ; uint32_t type_token_id
		i32 323; uint32_t java_map_index
	} ; 11
], align 16

@module26_managed_to_java = internal dso_local constant [6 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 777; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 1296; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 1206; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 1237; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 623; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 145; uint32_t java_map_index
	} ; 5
], align 16

@module26_managed_to_java_duplicates = internal dso_local constant [3 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 623; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 145; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 777; uint32_t java_map_index
	} ; 2
], align 16

@module27_managed_to_java = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1185; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 221; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 85; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 1186; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 626; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 573; uint32_t java_map_index
	} ; 6
], align 16

@module27_managed_to_java_duplicates = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1185; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 221; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 85; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 1186; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 63; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 626; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 573; uint32_t java_map_index
	} ; 6
], align 16

@module28_managed_to_java = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 1142; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 557; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 733; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 251; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 1101; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 1209; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 235; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 704; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 665; uint32_t java_map_index
	} ; 9
], align 16

@module28_managed_to_java_duplicates = internal dso_local constant [9 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 1142; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 143; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 557; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 251; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 1101; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 1209; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 235; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200003b, ; uint32_t type_token_id
		i32 704; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 665; uint32_t java_map_index
	} ; 8
], align 16

@module29_managed_to_java = internal dso_local constant [14 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 1136; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 748; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 978; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 491; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 944; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 432; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 886; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 642; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000040, ; uint32_t type_token_id
		i32 892; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000044, ; uint32_t type_token_id
		i32 304; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 1077; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 151; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 408; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 1171; uint32_t java_map_index
	} ; 13
], align 16

@module29_managed_to_java_duplicates = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 1136; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 1136; uint32_t java_map_index
	} ; 1
], align 16

@module30_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000002, ; uint32_t type_token_id
		i32 414; uint32_t java_map_index
	} ; 0
], align 4

@module31_managed_to_java = internal dso_local constant [41 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 296; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 357; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 1050; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 86; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 971; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000053, ; uint32_t type_token_id
		i32 381; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000054, ; uint32_t type_token_id
		i32 411; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000055, ; uint32_t type_token_id
		i32 88; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000056, ; uint32_t type_token_id
		i32 541; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000058, ; uint32_t type_token_id
		i32 485; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000059, ; uint32_t type_token_id
		i32 725; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 723; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 544; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 462; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000061, ; uint32_t type_token_id
		i32 1249; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000062, ; uint32_t type_token_id
		i32 883; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000063, ; uint32_t type_token_id
		i32 377; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000065, ; uint32_t type_token_id
		i32 34; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000067, ; uint32_t type_token_id
		i32 522; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000069, ; uint32_t type_token_id
		i32 506; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 911; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 855; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 696; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 193; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 1231; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 297; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 631; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 547; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 1126; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 876; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 1317; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 574; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 1146; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 545; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 54; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 1044; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 1285; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 116; uint32_t java_map_index
	} ; 40
], align 16

@module31_managed_to_java_duplicates = internal dso_local constant [21 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 357; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 1050; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000052, ; uint32_t type_token_id
		i32 971; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000057, ; uint32_t type_token_id
		i32 541; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 723; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 462; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000060, ; uint32_t type_token_id
		i32 353; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000064, ; uint32_t type_token_id
		i32 377; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000066, ; uint32_t type_token_id
		i32 883; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000068, ; uint32_t type_token_id
		i32 522; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 417; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 506; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 696; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 1231; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 297; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 124; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 876; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 574; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 54; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 1044; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 116; uint32_t java_map_index
	} ; 20
], align 16

@module32_managed_to_java = internal dso_local constant [20 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 1211; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 1043; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000025, ; uint32_t type_token_id
		i32 378; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000026, ; uint32_t type_token_id
		i32 482; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 810; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 551; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 1145; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 424; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 1059; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 821; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 584; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000046, ; uint32_t type_token_id
		i32 337; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000048, ; uint32_t type_token_id
		i32 387; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 694; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 1108; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 1258; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 438; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000050, ; uint32_t type_token_id
		i32 1001; uint32_t java_map_index
	} ; 19
], align 16

@module32_managed_to_java_duplicates = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 810; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 302; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 424; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 1059; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 821; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000045, ; uint32_t type_token_id
		i32 351; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000047, ; uint32_t type_token_id
		i32 337; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000049, ; uint32_t type_token_id
		i32 387; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 1108; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000051, ; uint32_t type_token_id
		i32 1001; uint32_t java_map_index
	} ; 9
], align 16

@module33_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 290; uint32_t java_map_index
	} ; 0
], align 4

@module34_managed_to_java = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 65; uint32_t java_map_index
	} ; 0
], align 4

@module35_managed_to_java = internal dso_local constant [109 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000338, ; uint32_t type_token_id
		i32 206; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000339, ; uint32_t type_token_id
		i32 728; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 1195; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200034b, ; uint32_t type_token_id
		i32 1158; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200034c, ; uint32_t type_token_id
		i32 947; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 806; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 594; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 383; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000352, ; uint32_t type_token_id
		i32 1300; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000353, ; uint32_t type_token_id
		i32 1130; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000355, ; uint32_t type_token_id
		i32 760; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000356, ; uint32_t type_token_id
		i32 321; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000359, ; uint32_t type_token_id
		i32 310; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200035c, ; uint32_t type_token_id
		i32 455; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200036a, ; uint32_t type_token_id
		i32 46; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200036b, ; uint32_t type_token_id
		i32 299; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000379, ; uint32_t type_token_id
		i32 319; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200037b, ; uint32_t type_token_id
		i32 227; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200037c, ; uint32_t type_token_id
		i32 489; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 163; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x0200037e, ; uint32_t type_token_id
		i32 834; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x0200037f, ; uint32_t type_token_id
		i32 561; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000380, ; uint32_t type_token_id
		i32 861; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000381, ; uint32_t type_token_id
		i32 608; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000382, ; uint32_t type_token_id
		i32 703; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x02000383, ; uint32_t type_token_id
		i32 1113; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x02000384, ; uint32_t type_token_id
		i32 1019; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x02000385, ; uint32_t type_token_id
		i32 1316; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x02000386, ; uint32_t type_token_id
		i32 15; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000387, ; uint32_t type_token_id
		i32 1166; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000388, ; uint32_t type_token_id
		i32 693; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x0200038b, ; uint32_t type_token_id
		i32 1027; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000395, ; uint32_t type_token_id
		i32 739; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000396, ; uint32_t type_token_id
		i32 218; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000397, ; uint32_t type_token_id
		i32 865; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000398, ; uint32_t type_token_id
		i32 190; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000399, ; uint32_t type_token_id
		i32 795; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x0200039a, ; uint32_t type_token_id
		i32 109; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200039b, ; uint32_t type_token_id
		i32 1244; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200039c, ; uint32_t type_token_id
		i32 1104; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200039e, ; uint32_t type_token_id
		i32 854; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x0200039f, ; uint32_t type_token_id
		i32 1280; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x020003a0, ; uint32_t type_token_id
		i32 736; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x020003a4, ; uint32_t type_token_id
		i32 634; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020003b0, ; uint32_t type_token_id
		i32 191; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020003b1, ; uint32_t type_token_id
		i32 454; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020003b2, ; uint32_t type_token_id
		i32 1116; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020003b4, ; uint32_t type_token_id
		i32 1269; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020003b5, ; uint32_t type_token_id
		i32 391; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020003b6, ; uint32_t type_token_id
		i32 1222; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020003b7, ; uint32_t type_token_id
		i32 72; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020003b8, ; uint32_t type_token_id
		i32 13; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020003b9, ; uint32_t type_token_id
		i32 1235; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020003ba, ; uint32_t type_token_id
		i32 568; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020003bb, ; uint32_t type_token_id
		i32 133; uint32_t java_map_index
	}, ; 54
	%struct.TypeMapModuleEntry {
		i32 u0x020003bc, ; uint32_t type_token_id
		i32 198; uint32_t java_map_index
	}, ; 55
	%struct.TypeMapModuleEntry {
		i32 u0x020003bd, ; uint32_t type_token_id
		i32 1247; uint32_t java_map_index
	}, ; 56
	%struct.TypeMapModuleEntry {
		i32 u0x020003be, ; uint32_t type_token_id
		i32 1122; uint32_t java_map_index
	}, ; 57
	%struct.TypeMapModuleEntry {
		i32 u0x020003bf, ; uint32_t type_token_id
		i32 247; uint32_t java_map_index
	}, ; 58
	%struct.TypeMapModuleEntry {
		i32 u0x020003c1, ; uint32_t type_token_id
		i32 771; uint32_t java_map_index
	}, ; 59
	%struct.TypeMapModuleEntry {
		i32 u0x020003c2, ; uint32_t type_token_id
		i32 661; uint32_t java_map_index
	}, ; 60
	%struct.TypeMapModuleEntry {
		i32 u0x020003c3, ; uint32_t type_token_id
		i32 243; uint32_t java_map_index
	}, ; 61
	%struct.TypeMapModuleEntry {
		i32 u0x020003c4, ; uint32_t type_token_id
		i32 1042; uint32_t java_map_index
	}, ; 62
	%struct.TypeMapModuleEntry {
		i32 u0x020003c6, ; uint32_t type_token_id
		i32 277; uint32_t java_map_index
	}, ; 63
	%struct.TypeMapModuleEntry {
		i32 u0x020003ce, ; uint32_t type_token_id
		i32 946; uint32_t java_map_index
	}, ; 64
	%struct.TypeMapModuleEntry {
		i32 u0x020003cf, ; uint32_t type_token_id
		i32 1112; uint32_t java_map_index
	}, ; 65
	%struct.TypeMapModuleEntry {
		i32 u0x020003d0, ; uint32_t type_token_id
		i32 705; uint32_t java_map_index
	}, ; 66
	%struct.TypeMapModuleEntry {
		i32 u0x020003d1, ; uint32_t type_token_id
		i32 646; uint32_t java_map_index
	}, ; 67
	%struct.TypeMapModuleEntry {
		i32 u0x020003d2, ; uint32_t type_token_id
		i32 203; uint32_t java_map_index
	}, ; 68
	%struct.TypeMapModuleEntry {
		i32 u0x020003d3, ; uint32_t type_token_id
		i32 324; uint32_t java_map_index
	}, ; 69
	%struct.TypeMapModuleEntry {
		i32 u0x020003d6, ; uint32_t type_token_id
		i32 533; uint32_t java_map_index
	}, ; 70
	%struct.TypeMapModuleEntry {
		i32 u0x020003d7, ; uint32_t type_token_id
		i32 231; uint32_t java_map_index
	}, ; 71
	%struct.TypeMapModuleEntry {
		i32 u0x020003d9, ; uint32_t type_token_id
		i32 118; uint32_t java_map_index
	}, ; 72
	%struct.TypeMapModuleEntry {
		i32 u0x020003da, ; uint32_t type_token_id
		i32 1311; uint32_t java_map_index
	}, ; 73
	%struct.TypeMapModuleEntry {
		i32 u0x020003dc, ; uint32_t type_token_id
		i32 50; uint32_t java_map_index
	}, ; 74
	%struct.TypeMapModuleEntry {
		i32 u0x020003dd, ; uint32_t type_token_id
		i32 532; uint32_t java_map_index
	}, ; 75
	%struct.TypeMapModuleEntry {
		i32 u0x020003df, ; uint32_t type_token_id
		i32 1220; uint32_t java_map_index
	}, ; 76
	%struct.TypeMapModuleEntry {
		i32 u0x020003e3, ; uint32_t type_token_id
		i32 148; uint32_t java_map_index
	}, ; 77
	%struct.TypeMapModuleEntry {
		i32 u0x020003e4, ; uint32_t type_token_id
		i32 846; uint32_t java_map_index
	}, ; 78
	%struct.TypeMapModuleEntry {
		i32 u0x020004a2, ; uint32_t type_token_id
		i32 233; uint32_t java_map_index
	}, ; 79
	%struct.TypeMapModuleEntry {
		i32 u0x02000573, ; uint32_t type_token_id
		i32 142; uint32_t java_map_index
	}, ; 80
	%struct.TypeMapModuleEntry {
		i32 u0x020005f7, ; uint32_t type_token_id
		i32 472; uint32_t java_map_index
	}, ; 81
	%struct.TypeMapModuleEntry {
		i32 u0x020005fd, ; uint32_t type_token_id
		i32 954; uint32_t java_map_index
	}, ; 82
	%struct.TypeMapModuleEntry {
		i32 u0x020005fe, ; uint32_t type_token_id
		i32 1092; uint32_t java_map_index
	}, ; 83
	%struct.TypeMapModuleEntry {
		i32 u0x0200060b, ; uint32_t type_token_id
		i32 635; uint32_t java_map_index
	}, ; 84
	%struct.TypeMapModuleEntry {
		i32 u0x02000618, ; uint32_t type_token_id
		i32 629; uint32_t java_map_index
	}, ; 85
	%struct.TypeMapModuleEntry {
		i32 u0x0200061a, ; uint32_t type_token_id
		i32 613; uint32_t java_map_index
	}, ; 86
	%struct.TypeMapModuleEntry {
		i32 u0x0200061b, ; uint32_t type_token_id
		i32 929; uint32_t java_map_index
	}, ; 87
	%struct.TypeMapModuleEntry {
		i32 u0x0200061c, ; uint32_t type_token_id
		i32 727; uint32_t java_map_index
	}, ; 88
	%struct.TypeMapModuleEntry {
		i32 u0x02000623, ; uint32_t type_token_id
		i32 1100; uint32_t java_map_index
	}, ; 89
	%struct.TypeMapModuleEntry {
		i32 u0x02000626, ; uint32_t type_token_id
		i32 1068; uint32_t java_map_index
	}, ; 90
	%struct.TypeMapModuleEntry {
		i32 u0x02000627, ; uint32_t type_token_id
		i32 820; uint32_t java_map_index
	}, ; 91
	%struct.TypeMapModuleEntry {
		i32 u0x02000628, ; uint32_t type_token_id
		i32 1028; uint32_t java_map_index
	}, ; 92
	%struct.TypeMapModuleEntry {
		i32 u0x0200062b, ; uint32_t type_token_id
		i32 1310; uint32_t java_map_index
	}, ; 93
	%struct.TypeMapModuleEntry {
		i32 u0x0200062f, ; uint32_t type_token_id
		i32 314; uint32_t java_map_index
	}, ; 94
	%struct.TypeMapModuleEntry {
		i32 u0x02000630, ; uint32_t type_token_id
		i32 599; uint32_t java_map_index
	}, ; 95
	%struct.TypeMapModuleEntry {
		i32 u0x02000639, ; uint32_t type_token_id
		i32 566; uint32_t java_map_index
	}, ; 96
	%struct.TypeMapModuleEntry {
		i32 u0x0200063c, ; uint32_t type_token_id
		i32 569; uint32_t java_map_index
	}, ; 97
	%struct.TypeMapModuleEntry {
		i32 u0x02000640, ; uint32_t type_token_id
		i32 1148; uint32_t java_map_index
	}, ; 98
	%struct.TypeMapModuleEntry {
		i32 u0x02000646, ; uint32_t type_token_id
		i32 986; uint32_t java_map_index
	}, ; 99
	%struct.TypeMapModuleEntry {
		i32 u0x02000647, ; uint32_t type_token_id
		i32 92; uint32_t java_map_index
	}, ; 100
	%struct.TypeMapModuleEntry {
		i32 u0x02000648, ; uint32_t type_token_id
		i32 149; uint32_t java_map_index
	}, ; 101
	%struct.TypeMapModuleEntry {
		i32 u0x02000649, ; uint32_t type_token_id
		i32 578; uint32_t java_map_index
	}, ; 102
	%struct.TypeMapModuleEntry {
		i32 u0x0200064b, ; uint32_t type_token_id
		i32 334; uint32_t java_map_index
	}, ; 103
	%struct.TypeMapModuleEntry {
		i32 u0x0200064c, ; uint32_t type_token_id
		i32 1023; uint32_t java_map_index
	}, ; 104
	%struct.TypeMapModuleEntry {
		i32 u0x020006b3, ; uint32_t type_token_id
		i32 483; uint32_t java_map_index
	}, ; 105
	%struct.TypeMapModuleEntry {
		i32 u0x020006b6, ; uint32_t type_token_id
		i32 335; uint32_t java_map_index
	}, ; 106
	%struct.TypeMapModuleEntry {
		i32 u0x020006b7, ; uint32_t type_token_id
		i32 195; uint32_t java_map_index
	}, ; 107
	%struct.TypeMapModuleEntry {
		i32 u0x020006bf, ; uint32_t type_token_id
		i32 956; uint32_t java_map_index
	} ; 108
], align 16

@module36_managed_to_java = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000003, ; uint32_t type_token_id
		i32 226; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 794; uint32_t java_map_index
	} ; 1
], align 16

@module36_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 794; uint32_t java_map_index
	} ; 0
], align 4

@module37_managed_to_java = internal dso_local constant [2 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1017; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 396; uint32_t java_map_index
	} ; 1
], align 16

@module38_managed_to_java = internal dso_local constant [24 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 832; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 909; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 250; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 123; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 1198; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 1004; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 803; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 126; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 963; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000021, ; uint32_t type_token_id
		i32 1008; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 605; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000025, ; uint32_t type_token_id
		i32 1109; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x02000027, ; uint32_t type_token_id
		i32 382; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000028, ; uint32_t type_token_id
		i32 1165; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000029, ; uint32_t type_token_id
		i32 852; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 766; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 679; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 471; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 1250; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000031, ; uint32_t type_token_id
		i32 346; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000033, ; uint32_t type_token_id
		i32 1299; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000035, ; uint32_t type_token_id
		i32 1174; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000037, ; uint32_t type_token_id
		i32 182; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000039, ; uint32_t type_token_id
		i32 611; uint32_t java_map_index
	} ; 23
], align 16

@module38_managed_to_java_duplicates = internal dso_local constant [19 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 832; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 909; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 250; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 123; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000019, ; uint32_t type_token_id
		i32 1198; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 1004; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 803; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 126; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 1008; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000024, ; uint32_t type_token_id
		i32 605; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000026, ; uint32_t type_token_id
		i32 1109; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 679; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200002e, ; uint32_t type_token_id
		i32 471; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x02000030, ; uint32_t type_token_id
		i32 1250; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x02000032, ; uint32_t type_token_id
		i32 346; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x02000034, ; uint32_t type_token_id
		i32 1299; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x02000036, ; uint32_t type_token_id
		i32 1174; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000038, ; uint32_t type_token_id
		i32 182; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 611; uint32_t java_map_index
	} ; 18
], align 16

@module39_managed_to_java = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 546; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 537; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 352; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000011, ; uint32_t type_token_id
		i32 618; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000012, ; uint32_t type_token_id
		i32 1268; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000013, ; uint32_t type_token_id
		i32 1058; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 949; uint32_t java_map_index
	} ; 6
], align 16

@module39_managed_to_java_duplicates = internal dso_local constant [5 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 537; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000010, ; uint32_t type_token_id
		i32 352; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000014, ; uint32_t type_token_id
		i32 1058; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000015, ; uint32_t type_token_id
		i32 1268; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 618; uint32_t java_map_index
	} ; 4
], align 16

@module40_managed_to_java = internal dso_local constant [7 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000004, ; uint32_t type_token_id
		i32 1036; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000005, ; uint32_t type_token_id
		i32 1241; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000006, ; uint32_t type_token_id
		i32 502; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 360; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 751; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1005; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 924; uint32_t java_map_index
	} ; 6
], align 16

@module40_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 924; uint32_t java_map_index
	} ; 0
], align 4

@module41_managed_to_java = internal dso_local constant [4 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000016, ; uint32_t type_token_id
		i32 922; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000017, ; uint32_t type_token_id
		i32 474; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 934; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 1090; uint32_t java_map_index
	} ; 3
], align 16

@module41_managed_to_java_duplicates = internal dso_local constant [1 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000018, ; uint32_t type_token_id
		i32 474; uint32_t java_map_index
	} ; 0
], align 4

@module42_managed_to_java = internal dso_local constant [10 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x02000007, ; uint32_t type_token_id
		i32 780; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x02000008, ; uint32_t type_token_id
		i32 138; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000009, ; uint32_t type_token_id
		i32 318; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 119; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 1131; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 640; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 1041; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000020, ; uint32_t type_token_id
		i32 1069; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000022, ; uint32_t type_token_id
		i32 407; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000023, ; uint32_t type_token_id
		i32 420; uint32_t java_map_index
	} ; 9
], align 16

@module43_managed_to_java = internal dso_local constant [55 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 964; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 1329; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000070, ; uint32_t type_token_id
		i32 782; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000071, ; uint32_t type_token_id
		i32 1000; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x02000072, ; uint32_t type_token_id
		i32 974; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x02000073, ; uint32_t type_token_id
		i32 349; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000074, ; uint32_t type_token_id
		i32 1292; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x02000075, ; uint32_t type_token_id
		i32 1205; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x02000076, ; uint32_t type_token_id
		i32 240; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x02000077, ; uint32_t type_token_id
		i32 701; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x02000078, ; uint32_t type_token_id
		i32 516; uint32_t java_map_index
	}, ; 10
	%struct.TypeMapModuleEntry {
		i32 u0x02000079, ; uint32_t type_token_id
		i32 645; uint32_t java_map_index
	}, ; 11
	%struct.TypeMapModuleEntry {
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 493; uint32_t java_map_index
	}, ; 12
	%struct.TypeMapModuleEntry {
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 935; uint32_t java_map_index
	}, ; 13
	%struct.TypeMapModuleEntry {
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 958; uint32_t java_map_index
	}, ; 14
	%struct.TypeMapModuleEntry {
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 209; uint32_t java_map_index
	}, ; 15
	%struct.TypeMapModuleEntry {
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 1049; uint32_t java_map_index
	}, ; 16
	%struct.TypeMapModuleEntry {
		i32 u0x02000080, ; uint32_t type_token_id
		i32 888; uint32_t java_map_index
	}, ; 17
	%struct.TypeMapModuleEntry {
		i32 u0x02000081, ; uint32_t type_token_id
		i32 1084; uint32_t java_map_index
	}, ; 18
	%struct.TypeMapModuleEntry {
		i32 u0x02000083, ; uint32_t type_token_id
		i32 58; uint32_t java_map_index
	}, ; 19
	%struct.TypeMapModuleEntry {
		i32 u0x02000084, ; uint32_t type_token_id
		i32 174; uint32_t java_map_index
	}, ; 20
	%struct.TypeMapModuleEntry {
		i32 u0x02000085, ; uint32_t type_token_id
		i32 1070; uint32_t java_map_index
	}, ; 21
	%struct.TypeMapModuleEntry {
		i32 u0x02000086, ; uint32_t type_token_id
		i32 790; uint32_t java_map_index
	}, ; 22
	%struct.TypeMapModuleEntry {
		i32 u0x02000087, ; uint32_t type_token_id
		i32 1083; uint32_t java_map_index
	}, ; 23
	%struct.TypeMapModuleEntry {
		i32 u0x02000089, ; uint32_t type_token_id
		i32 99; uint32_t java_map_index
	}, ; 24
	%struct.TypeMapModuleEntry {
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 57; uint32_t java_map_index
	}, ; 25
	%struct.TypeMapModuleEntry {
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 1082; uint32_t java_map_index
	}, ; 26
	%struct.TypeMapModuleEntry {
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 478; uint32_t java_map_index
	}, ; 27
	%struct.TypeMapModuleEntry {
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 160; uint32_t java_map_index
	}, ; 28
	%struct.TypeMapModuleEntry {
		i32 u0x02000090, ; uint32_t type_token_id
		i32 595; uint32_t java_map_index
	}, ; 29
	%struct.TypeMapModuleEntry {
		i32 u0x02000092, ; uint32_t type_token_id
		i32 1191; uint32_t java_map_index
	}, ; 30
	%struct.TypeMapModuleEntry {
		i32 u0x02000093, ; uint32_t type_token_id
		i32 1200; uint32_t java_map_index
	}, ; 31
	%struct.TypeMapModuleEntry {
		i32 u0x02000094, ; uint32_t type_token_id
		i32 1048; uint32_t java_map_index
	}, ; 32
	%struct.TypeMapModuleEntry {
		i32 u0x02000095, ; uint32_t type_token_id
		i32 1212; uint32_t java_map_index
	}, ; 33
	%struct.TypeMapModuleEntry {
		i32 u0x02000096, ; uint32_t type_token_id
		i32 412; uint32_t java_map_index
	}, ; 34
	%struct.TypeMapModuleEntry {
		i32 u0x02000097, ; uint32_t type_token_id
		i32 505; uint32_t java_map_index
	}, ; 35
	%struct.TypeMapModuleEntry {
		i32 u0x02000098, ; uint32_t type_token_id
		i32 1115; uint32_t java_map_index
	}, ; 36
	%struct.TypeMapModuleEntry {
		i32 u0x02000099, ; uint32_t type_token_id
		i32 601; uint32_t java_map_index
	}, ; 37
	%struct.TypeMapModuleEntry {
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 992; uint32_t java_map_index
	}, ; 38
	%struct.TypeMapModuleEntry {
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 1215; uint32_t java_map_index
	}, ; 39
	%struct.TypeMapModuleEntry {
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 681; uint32_t java_map_index
	}, ; 40
	%struct.TypeMapModuleEntry {
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 64; uint32_t java_map_index
	}, ; 41
	%struct.TypeMapModuleEntry {
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 155; uint32_t java_map_index
	}, ; 42
	%struct.TypeMapModuleEntry {
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 121; uint32_t java_map_index
	}, ; 43
	%struct.TypeMapModuleEntry {
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 1228; uint32_t java_map_index
	}, ; 44
	%struct.TypeMapModuleEntry {
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 1133; uint32_t java_map_index
	}, ; 45
	%struct.TypeMapModuleEntry {
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 222; uint32_t java_map_index
	}, ; 46
	%struct.TypeMapModuleEntry {
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 548; uint32_t java_map_index
	}, ; 47
	%struct.TypeMapModuleEntry {
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 1307; uint32_t java_map_index
	}, ; 48
	%struct.TypeMapModuleEntry {
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 23; uint32_t java_map_index
	}, ; 49
	%struct.TypeMapModuleEntry {
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 372; uint32_t java_map_index
	}, ; 50
	%struct.TypeMapModuleEntry {
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 1298; uint32_t java_map_index
	}, ; 51
	%struct.TypeMapModuleEntry {
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 664; uint32_t java_map_index
	}, ; 52
	%struct.TypeMapModuleEntry {
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 908; uint32_t java_map_index
	}, ; 53
	%struct.TypeMapModuleEntry {
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 1011; uint32_t java_map_index
	} ; 54
], align 16

@module43_managed_to_java_duplicates = internal dso_local constant [11 x %struct.TypeMapModuleEntry] [
	%struct.TypeMapModuleEntry {
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 1329; uint32_t java_map_index
	}, ; 0
	%struct.TypeMapModuleEntry {
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 958; uint32_t java_map_index
	}, ; 1
	%struct.TypeMapModuleEntry {
		i32 u0x02000082, ; uint32_t type_token_id
		i32 1084; uint32_t java_map_index
	}, ; 2
	%struct.TypeMapModuleEntry {
		i32 u0x02000088, ; uint32_t type_token_id
		i32 1083; uint32_t java_map_index
	}, ; 3
	%struct.TypeMapModuleEntry {
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 1082; uint32_t java_map_index
	}, ; 4
	%struct.TypeMapModuleEntry {
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 160; uint32_t java_map_index
	}, ; 5
	%struct.TypeMapModuleEntry {
		i32 u0x02000091, ; uint32_t type_token_id
		i32 595; uint32_t java_map_index
	}, ; 6
	%struct.TypeMapModuleEntry {
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 121; uint32_t java_map_index
	}, ; 7
	%struct.TypeMapModuleEntry {
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 1133; uint32_t java_map_index
	}, ; 8
	%struct.TypeMapModuleEntry {
		i32 u0x020000a9, ; uint32_t type_token_id
		i32 372; uint32_t java_map_index
	}, ; 9
	%struct.TypeMapModuleEntry {
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 908; uint32_t java_map_index
	} ; 10
], align 16

; Java to managed map
@map_java = dso_local local_unnamed_addr constant [1333 x %struct.TypeMapJava] [
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 58; uint32_t java_name_index
	}, ; 0
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 955; uint32_t java_name_index
	}, ; 1
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 977; uint32_t java_name_index
	}, ; 2
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 719; uint32_t java_name_index
	}, ; 3
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 165; uint32_t java_name_index
	}, ; 4
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000b7, ; uint32_t type_token_id
		i32 963; uint32_t java_name_index
	}, ; 5
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ee, ; uint32_t type_token_id
		i32 22; uint32_t java_name_index
	}, ; 6
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000139, ; uint32_t type_token_id
		i32 64; uint32_t java_name_index
	}, ; 7
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000098, ; uint32_t type_token_id
		i32 950; uint32_t java_name_index
	}, ; 8
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 972; uint32_t java_name_index
	}, ; 9
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 483; uint32_t java_name_index
	}, ; 10
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200046f, ; uint32_t type_token_id
		i32 503; uint32_t java_name_index
	}, ; 11
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 901; uint32_t java_name_index
	}, ; 12
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b8, ; uint32_t type_token_id
		i32 1184; uint32_t java_name_index
	}, ; 13
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d7, ; uint32_t type_token_id
		i32 823; uint32_t java_name_index
	}, ; 14
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000386, ; uint32_t type_token_id
		i32 1153; uint32_t java_name_index
	}, ; 15
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c0, ; uint32_t type_token_id
		i32 271; uint32_t java_name_index
	}, ; 16
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 655; uint32_t java_name_index
	}, ; 17
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 556; uint32_t java_name_index
	}, ; 18
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 23; uint32_t java_name_index
	}, ; 19
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 992; uint32_t java_name_index
	}, ; 20
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001bd, ; uint32_t type_token_id
		i32 139; uint32_t java_name_index
	}, ; 21
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000054, ; uint32_t type_token_id
		i32 754; uint32_t java_name_index
	}, ; 22
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 1327; uint32_t java_name_index
	}, ; 23
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 207; uint32_t java_name_index
	}, ; 24
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 156; uint32_t java_name_index
	}, ; 25
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000205, ; uint32_t type_token_id
		i32 859; uint32_t java_name_index
	}, ; 26
	%struct.TypeMapJava {
		i32 13, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 650; uint32_t java_name_index
	}, ; 27
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 872; uint32_t java_name_index
	}, ; 28
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e6, ; uint32_t type_token_id
		i32 837; uint32_t java_name_index
	}, ; 29
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c1, ; uint32_t type_token_id
		i32 406; uint32_t java_name_index
	}, ; 30
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200001f, ; uint32_t type_token_id
		i32 557; uint32_t java_name_index
	}, ; 31
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000402, ; uint32_t type_token_id
		i32 438; uint32_t java_name_index
	}, ; 32
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000047, ; uint32_t type_token_id
		i32 744; uint32_t java_name_index
	}, ; 33
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000065, ; uint32_t type_token_id
		i32 1068; uint32_t java_name_index
	}, ; 34
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d6, ; uint32_t type_token_id
		i32 822; uint32_t java_name_index
	}, ; 35
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000098, ; uint32_t type_token_id
		i32 787; uint32_t java_name_index
	}, ; 36
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000454, ; uint32_t type_token_id
		i32 488; uint32_t java_name_index
	}, ; 37
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 6; uint32_t java_name_index
	}, ; 38
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 565; uint32_t java_name_index
	}, ; 39
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a8, ; uint32_t type_token_id
		i32 258; uint32_t java_name_index
	}, ; 40
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 697; uint32_t java_name_index
	}, ; 41
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003ac, ; uint32_t type_token_id
		i32 393; uint32_t java_name_index
	}, ; 42
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 984; uint32_t java_name_index
	}, ; 43
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002dc, ; uint32_t type_token_id
		i32 284; uint32_t java_name_index
	}, ; 44
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000067, ; uint32_t type_token_id
		i32 618; uint32_t java_name_index
	}, ; 45
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200036a, ; uint32_t type_token_id
		i32 1135; uint32_t java_name_index
	}, ; 46
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 492; uint32_t java_name_index
	}, ; 47
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200020e, ; uint32_t type_token_id
		i32 193; uint32_t java_name_index
	}, ; 48
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 175; uint32_t java_name_index
	}, ; 49
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003dc, ; uint32_t type_token_id
		i32 1209; uint32_t java_name_index
	}, ; 50
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ef, ; uint32_t type_token_id
		i32 845; uint32_t java_name_index
	}, ; 51
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 85; uint32_t java_name_index
	}, ; 52
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003fb, ; uint32_t type_token_id
		i32 434; uint32_t java_name_index
	}, ; 53
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 1087; uint32_t java_name_index
	}, ; 54
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000210, ; uint32_t type_token_id
		i32 864; uint32_t java_name_index
	}, ; 55
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001eb, ; uint32_t type_token_id
		i32 170; uint32_t java_name_index
	}, ; 56
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 1303; uint32_t java_name_index
	}, ; 57
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000083, ; uint32_t type_token_id
		i32 1297; uint32_t java_name_index
	}, ; 58
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 601; uint32_t java_name_index
	}, ; 59
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000022, ; uint32_t type_token_id
		i32 560; uint32_t java_name_index
	}, ; 60
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 384; uint32_t java_name_index
	}, ; 61
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200015f, ; uint32_t type_token_id
		i32 82; uint32_t java_name_index
	}, ; 62
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1024; uint32_t java_name_index
	}, ; 63
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 1319; uint32_t java_name_index
	}, ; 64
	%struct.TypeMapJava {
		i32 34, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 1112; uint32_t java_name_index
	}, ; 65
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 267; uint32_t java_name_index
	}, ; 66
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 924; uint32_t java_name_index
	}, ; 67
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200031c, ; uint32_t type_token_id
		i32 302; uint32_t java_name_index
	}, ; 68
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 120; uint32_t java_name_index
	}, ; 69
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000f6, ; uint32_t type_token_id
		i32 993; uint32_t java_name_index
	}, ; 70
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000311, ; uint32_t type_token_id
		i32 300; uint32_t java_name_index
	}, ; 71
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b7, ; uint32_t type_token_id
		i32 1183; uint32_t java_name_index
	}, ; 72
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 979; uint32_t java_name_index
	}, ; 73
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 388; uint32_t java_name_index
	}, ; 74
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 116; uint32_t java_name_index
	}, ; 75
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000378, ; uint32_t type_token_id
		i32 362; uint32_t java_name_index
	}, ; 76
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 720; uint32_t java_name_index
	}, ; 77
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 1002; uint32_t java_name_index
	}, ; 78
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000362, ; uint32_t type_token_id
		i32 344; uint32_t java_name_index
	}, ; 79
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000356, ; uint32_t type_token_id
		i32 332; uint32_t java_name_index
	}, ; 80
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000bf, ; uint32_t type_token_id
		i32 966; uint32_t java_name_index
	}, ; 81
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000065, ; uint32_t type_token_id
		i32 616; uint32_t java_name_index
	}, ; 82
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 996; uint32_t java_name_index
	}, ; 83
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b2, ; uint32_t type_token_id
		i32 130; uint32_t java_name_index
	}, ; 84
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1022; uint32_t java_name_index
	}, ; 85
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000050, ; uint32_t type_token_id
		i32 1053; uint32_t java_name_index
	}, ; 86
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 88; uint32_t java_name_index
	}, ; 87
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000055, ; uint32_t type_token_id
		i32 1057; uint32_t java_name_index
	}, ; 88
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200036c, ; uint32_t type_token_id
		i32 353; uint32_t java_name_index
	}, ; 89
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020002f0, ; uint32_t type_token_id
		i32 873; uint32_t java_name_index
	}, ; 90
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 900; uint32_t java_name_index
	}, ; 91
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000647, ; uint32_t type_token_id
		i32 1212; uint32_t java_name_index
	}, ; 92
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000354, ; uint32_t type_token_id
		i32 330; uint32_t java_name_index
	}, ; 93
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 690; uint32_t java_name_index
	}, ; 94
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f9, ; uint32_t type_token_id
		i32 853; uint32_t java_name_index
	}, ; 95
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000405, ; uint32_t type_token_id
		i32 441; uint32_t java_name_index
	}, ; 96
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000203, ; uint32_t type_token_id
		i32 186; uint32_t java_name_index
	}, ; 97
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 835; uint32_t java_name_index
	}, ; 98
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000089, ; uint32_t type_token_id
		i32 1302; uint32_t java_name_index
	}, ; 99
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200038f, ; uint32_t type_token_id
		i32 886; uint32_t java_name_index
	}, ; 100
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000394, ; uint32_t type_token_id
		i32 381; uint32_t java_name_index
	}, ; 101
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200041c, ; uint32_t type_token_id
		i32 457; uint32_t java_name_index
	}, ; 102
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200036e, ; uint32_t type_token_id
		i32 354; uint32_t java_name_index
	}, ; 103
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 252; uint32_t java_name_index
	}, ; 104
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200030f, ; uint32_t type_token_id
		i32 877; uint32_t java_name_index
	}, ; 105
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 29; uint32_t java_name_index
	}, ; 106
	%struct.TypeMapJava {
		i32 24, ; uint32_t module_index
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 1000; uint32_t java_name_index
	}, ; 107
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 455; uint32_t java_name_index
	}, ; 108
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1169; uint32_t java_name_index
	}, ; 109
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000377, ; uint32_t type_token_id
		i32 361; uint32_t java_name_index
	}, ; 110
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 770; uint32_t java_name_index
	}, ; 111
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000046, ; uint32_t type_token_id
		i32 667; uint32_t java_name_index
	}, ; 112
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000263, ; uint32_t type_token_id
		i32 230; uint32_t java_name_index
	}, ; 113
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 212; uint32_t java_name_index
	}, ; 114
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001c8, ; uint32_t type_token_id
		i32 145; uint32_t java_name_index
	}, ; 115
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 1090; uint32_t java_name_index
	}, ; 116
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000268, ; uint32_t type_token_id
		i32 233; uint32_t java_name_index
	}, ; 117
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003d9, ; uint32_t type_token_id
		i32 1207; uint32_t java_name_index
	}, ; 118
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x0200000a, ; uint32_t type_token_id
		i32 1273; uint32_t java_name_index
	}, ; 119
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 757; uint32_t java_name_index
	}, ; 120
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 1321; uint32_t java_name_index
	}, ; 121
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x02000028, ; uint32_t type_token_id
		i32 893; uint32_t java_name_index
	}, ; 122
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1229; uint32_t java_name_index
	}, ; 123
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200007c, ; uint32_t type_token_id
		i32 1079; uint32_t java_name_index
	}, ; 124
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f2, ; uint32_t type_token_id
		i32 25; uint32_t java_name_index
	}, ; 125
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1233; uint32_t java_name_index
	}, ; 126
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 189; uint32_t java_name_index
	}, ; 127
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000341, ; uint32_t type_token_id
		i32 313; uint32_t java_name_index
	}, ; 128
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001df, ; uint32_t type_token_id
		i32 161; uint32_t java_name_index
	}, ; 129
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000437, ; uint32_t type_token_id
		i32 474; uint32_t java_name_index
	}, ; 130
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000177, ; uint32_t type_token_id
		i32 99; uint32_t java_name_index
	}, ; 131
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 477; uint32_t java_name_index
	}, ; 132
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003bb, ; uint32_t type_token_id
		i32 1187; uint32_t java_name_index
	}, ; 133
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 672; uint32_t java_name_index
	}, ; 134
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 253; uint32_t java_name_index
	}, ; 135
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 169; uint32_t java_name_index
	}, ; 136
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e9, ; uint32_t type_token_id
		i32 291; uint32_t java_name_index
	}, ; 137
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1270; uint32_t java_name_index
	}, ; 138
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d6, ; uint32_t type_token_id
		i32 282; uint32_t java_name_index
	}, ; 139
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003cb, ; uint32_t type_token_id
		i32 411; uint32_t java_name_index
	}, ; 140
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000420, ; uint32_t type_token_id
		i32 459; uint32_t java_name_index
	}, ; 141
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000573, ; uint32_t type_token_id
		i32 1114; uint32_t java_name_index
	}, ; 142
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1028; uint32_t java_name_index
	}, ; 143
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 638; uint32_t java_name_index
	}, ; 144
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1019; uint32_t java_name_index
	}, ; 145
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 595; uint32_t java_name_index
	}, ; 146
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ef, ; uint32_t type_token_id
		i32 294; uint32_t java_name_index
	}, ; 147
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003e3, ; uint32_t type_token_id
		i32 1220; uint32_t java_name_index
	}, ; 148
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000648, ; uint32_t type_token_id
		i32 1213; uint32_t java_name_index
	}, ; 149
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 784; uint32_t java_name_index
	}, ; 150
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 1046; uint32_t java_name_index
	}, ; 151
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 251; uint32_t java_name_index
	}, ; 152
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 959; uint32_t java_name_index
	}, ; 153
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 653; uint32_t java_name_index
	}, ; 154
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 1320; uint32_t java_name_index
	}, ; 155
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e5, ; uint32_t type_token_id
		i32 986; uint32_t java_name_index
	}, ; 156
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f9, ; uint32_t type_token_id
		i32 433; uint32_t java_name_index
	}, ; 157
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 157; uint32_t java_name_index
	}, ; 158
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d8, ; uint32_t type_token_id
		i32 417; uint32_t java_name_index
	}, ; 159
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1306; uint32_t java_name_index
	}, ; 160
	%struct.TypeMapJava {
		i32 13, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 649; uint32_t java_name_index
	}, ; 161
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200043f, ; uint32_t type_token_id
		i32 479; uint32_t java_name_index
	}, ; 162
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 1142; uint32_t java_name_index
	}, ; 163
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 905; uint32_t java_name_index
	}, ; 164
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d1, ; uint32_t type_token_id
		i32 818; uint32_t java_name_index
	}, ; 165
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 183; uint32_t java_name_index
	}, ; 166
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 107; uint32_t java_name_index
	}, ; 167
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 194; uint32_t java_name_index
	}, ; 168
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000430, ; uint32_t type_token_id
		i32 469; uint32_t java_name_index
	}, ; 169
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 167; uint32_t java_name_index
	}, ; 170
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000095, ; uint32_t type_token_id
		i32 717; uint32_t java_name_index
	}, ; 171
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003bb, ; uint32_t type_token_id
		i32 402; uint32_t java_name_index
	}, ; 172
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 180; uint32_t java_name_index
	}, ; 173
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 1298; uint32_t java_name_index
	}, ; 174
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000361, ; uint32_t type_token_id
		i32 343; uint32_t java_name_index
	}, ; 175
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 712; uint32_t java_name_index
	}, ; 176
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 162; uint32_t java_name_index
	}, ; 177
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000063, ; uint32_t type_token_id
		i32 921; uint32_t java_name_index
	}, ; 178
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 629; uint32_t java_name_index
	}, ; 179
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 495; uint32_t java_name_index
	}, ; 180
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000383, ; uint32_t type_token_id
		i32 369; uint32_t java_name_index
	}, ; 181
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1248; uint32_t java_name_index
	}, ; 182
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 15; uint32_t java_name_index
	}, ; 183
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000071, ; uint32_t type_token_id
		i32 931; uint32_t java_name_index
	}, ; 184
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003af, ; uint32_t type_token_id
		i32 395; uint32_t java_name_index
	}, ; 185
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200048c, ; uint32_t type_token_id
		i32 526; uint32_t java_name_index
	}, ; 186
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000281, ; uint32_t type_token_id
		i32 243; uint32_t java_name_index
	}, ; 187
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 671; uint32_t java_name_index
	}, ; 188
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000372, ; uint32_t type_token_id
		i32 358; uint32_t java_name_index
	}, ; 189
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1167; uint32_t java_name_index
	}, ; 190
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b0, ; uint32_t type_token_id
		i32 1176; uint32_t java_name_index
	}, ; 191
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 899; uint32_t java_name_index
	}, ; 192
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 1075; uint32_t java_name_index
	}, ; 193
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 774; uint32_t java_name_index
	}, ; 194
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020006b7, ; uint32_t type_token_id
		i32 1219; uint32_t java_name_index
	}, ; 195
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000105, ; uint32_t type_token_id
		i32 36; uint32_t java_name_index
	}, ; 196
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000090, ; uint32_t type_token_id
		i32 714; uint32_t java_name_index
	}, ; 197
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003bc, ; uint32_t type_token_id
		i32 1188; uint32_t java_name_index
	}, ; 198
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000d0, ; uint32_t type_token_id
		i32 971; uint32_t java_name_index
	}, ; 199
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000116, ; uint32_t type_token_id
		i32 44; uint32_t java_name_index
	}, ; 200
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000229, ; uint32_t type_token_id
		i32 868; uint32_t java_name_index
	}, ; 201
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001db, ; uint32_t type_token_id
		i32 827; uint32_t java_name_index
	}, ; 202
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003d2, ; uint32_t type_token_id
		i32 1202; uint32_t java_name_index
	}, ; 203
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000307, ; uint32_t type_token_id
		i32 876; uint32_t java_name_index
	}, ; 204
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001a3, ; uint32_t type_token_id
		i32 812; uint32_t java_name_index
	}, ; 205
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000338, ; uint32_t type_token_id
		i32 1115; uint32_t java_name_index
	}, ; 206
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011b, ; uint32_t type_token_id
		i32 47; uint32_t java_name_index
	}, ; 207
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 553; uint32_t java_name_index
	}, ; 208
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 1293; uint32_t java_name_index
	}, ; 209
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200010c, ; uint32_t type_token_id
		i32 40; uint32_t java_name_index
	}, ; 210
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000173, ; uint32_t type_token_id
		i32 96; uint32_t java_name_index
	}, ; 211
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000209, ; uint32_t type_token_id
		i32 190; uint32_t java_name_index
	}, ; 212
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000013, ; uint32_t type_token_id
		i32 571; uint32_t java_name_index
	}, ; 213
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b0, ; uint32_t type_token_id
		i32 262; uint32_t java_name_index
	}, ; 214
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e0, ; uint32_t type_token_id
		i32 831; uint32_t java_name_index
	}, ; 215
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000357, ; uint32_t type_token_id
		i32 333; uint32_t java_name_index
	}, ; 216
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003ee, ; uint32_t type_token_id
		i32 426; uint32_t java_name_index
	}, ; 217
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000396, ; uint32_t type_token_id
		i32 1165; uint32_t java_name_index
	}, ; 218
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000179, ; uint32_t type_token_id
		i32 100; uint32_t java_name_index
	}, ; 219
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200015b, ; uint32_t type_token_id
		i32 79; uint32_t java_name_index
	}, ; 220
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1021; uint32_t java_name_index
	}, ; 221
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 1324; uint32_t java_name_index
	}, ; 222
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e7, ; uint32_t type_token_id
		i32 838; uint32_t java_name_index
	}, ; 223
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 13; uint32_t java_name_index
	}, ; 224
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000342, ; uint32_t type_token_id
		i32 314; uint32_t java_name_index
	}, ; 225
	%struct.TypeMapJava {
		i32 36, ; uint32_t module_index
		i32 u0x02000003, ; uint32_t type_token_id
		i32 1222; uint32_t java_name_index
	}, ; 226
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200037b, ; uint32_t type_token_id
		i32 1138; uint32_t java_name_index
	}, ; 227
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 600; uint32_t java_name_index
	}, ; 228
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200012f, ; uint32_t type_token_id
		i32 59; uint32_t java_name_index
	}, ; 229
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003fc, ; uint32_t type_token_id
		i32 435; uint32_t java_name_index
	}, ; 230
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003d7, ; uint32_t type_token_id
		i32 1206; uint32_t java_name_index
	}, ; 231
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000021, ; uint32_t type_token_id
		i32 582; uint32_t java_name_index
	}, ; 232
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020004a2, ; uint32_t type_token_id
		i32 1113; uint32_t java_name_index
	}, ; 233
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b8, ; uint32_t type_token_id
		i32 134; uint32_t java_name_index
	}, ; 234
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1034; uint32_t java_name_index
	}, ; 235
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000149, ; uint32_t type_token_id
		i32 72; uint32_t java_name_index
	}, ; 236
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000be, ; uint32_t type_token_id
		i32 965; uint32_t java_name_index
	}, ; 237
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001bb, ; uint32_t type_token_id
		i32 137; uint32_t java_name_index
	}, ; 238
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000205, ; uint32_t type_token_id
		i32 187; uint32_t java_name_index
	}, ; 239
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 1286; uint32_t java_name_index
	}, ; 240
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 144; uint32_t java_name_index
	}, ; 241
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000124, ; uint32_t type_token_id
		i32 54; uint32_t java_name_index
	}, ; 242
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003c3, ; uint32_t type_token_id
		i32 1195; uint32_t java_name_index
	}, ; 243
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 561; uint32_t java_name_index
	}, ; 244
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 2; uint32_t java_name_index
	}, ; 245
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020004a0, ; uint32_t type_token_id
		i32 539; uint32_t java_name_index
	}, ; 246
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003bf, ; uint32_t type_token_id
		i32 1192; uint32_t java_name_index
	}, ; 247
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 746; uint32_t java_name_index
	}, ; 248
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 237; uint32_t java_name_index
	}, ; 249
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1228; uint32_t java_name_index
	}, ; 250
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1031; uint32_t java_name_index
	}, ; 251
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000343, ; uint32_t type_token_id
		i32 315; uint32_t java_name_index
	}, ; 252
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x02000041, ; uint32_t type_token_id
		i32 1011; uint32_t java_name_index
	}, ; 253
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b7, ; uint32_t type_token_id
		i32 133; uint32_t java_name_index
	}, ; 254
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003b0, ; uint32_t type_token_id
		i32 396; uint32_t java_name_index
	}, ; 255
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003bf, ; uint32_t type_token_id
		i32 404; uint32_t java_name_index
	}, ; 256
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 912; uint32_t java_name_index
	}, ; 257
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200038d, ; uint32_t type_token_id
		i32 376; uint32_t java_name_index
	}, ; 258
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000393, ; uint32_t type_token_id
		i32 380; uint32_t java_name_index
	}, ; 259
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200046e, ; uint32_t type_token_id
		i32 502; uint32_t java_name_index
	}, ; 260
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 34; uint32_t java_name_index
	}, ; 261
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000058, ; uint32_t type_token_id
		i32 911; uint32_t java_name_index
	}, ; 262
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 239; uint32_t java_name_index
	}, ; 263
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d8, ; uint32_t type_token_id
		i32 824; uint32_t java_name_index
	}, ; 264
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 155; uint32_t java_name_index
	}, ; 265
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 737; uint32_t java_name_index
	}, ; 266
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 665; uint32_t java_name_index
	}, ; 267
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 679; uint32_t java_name_index
	}, ; 268
	%struct.TypeMapJava {
		i32 24, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 998; uint32_t java_name_index
	}, ; 269
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 449; uint32_t java_name_index
	}, ; 270
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 725; uint32_t java_name_index
	}, ; 271
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 551; uint32_t java_name_index
	}, ; 272
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e8, ; uint32_t type_token_id
		i32 290; uint32_t java_name_index
	}, ; 273
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000091, ; uint32_t type_token_id
		i32 715; uint32_t java_name_index
	}, ; 274
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200019a, ; uint32_t type_token_id
		i32 119; uint32_t java_name_index
	}, ; 275
	%struct.TypeMapJava {
		i32 24, ; uint32_t module_index
		i32 u0x02000060, ; uint32_t type_token_id
		i32 1001; uint32_t java_name_index
	}, ; 276
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003c6, ; uint32_t type_token_id
		i32 1197; uint32_t java_name_index
	}, ; 277
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 386; uint32_t java_name_index
	}, ; 278
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 4; uint32_t java_name_index
	}, ; 279
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d4, ; uint32_t type_token_id
		i32 820; uint32_t java_name_index
	}, ; 280
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000496, ; uint32_t type_token_id
		i32 531; uint32_t java_name_index
	}, ; 281
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 397; uint32_t java_name_index
	}, ; 282
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 423; uint32_t java_name_index
	}, ; 283
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000185, ; uint32_t type_token_id
		i32 108; uint32_t java_name_index
	}, ; 284
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 869; uint32_t java_name_index
	}, ; 285
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000488, ; uint32_t type_token_id
		i32 524; uint32_t java_name_index
	}, ; 286
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000252, ; uint32_t type_token_id
		i32 220; uint32_t java_name_index
	}, ; 287
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000101, ; uint32_t type_token_id
		i32 33; uint32_t java_name_index
	}, ; 288
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 545; uint32_t java_name_index
	}, ; 289
	%struct.TypeMapJava {
		i32 33, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 1111; uint32_t java_name_index
	}, ; 290
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000ea, ; uint32_t type_token_id
		i32 792; uint32_t java_name_index
	}, ; 291
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000215, ; uint32_t type_token_id
		i32 195; uint32_t java_name_index
	}, ; 292
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 154; uint32_t java_name_index
	}, ; 293
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000045, ; uint32_t type_token_id
		i32 666; uint32_t java_name_index
	}, ; 294
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 283; uint32_t java_name_index
	}, ; 295
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 1050; uint32_t java_name_index
	}, ; 296
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1077; uint32_t java_name_index
	}, ; 297
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000195, ; uint32_t type_token_id
		i32 803; uint32_t java_name_index
	}, ; 298
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200036b, ; uint32_t type_token_id
		i32 1136; uint32_t java_name_index
	}, ; 299
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 681; uint32_t java_name_index
	}, ; 300
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e2, ; uint32_t type_token_id
		i32 286; uint32_t java_name_index
	}, ; 301
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200002b, ; uint32_t type_token_id
		i32 1098; uint32_t java_name_index
	}, ; 302
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200021c, ; uint32_t type_token_id
		i32 200; uint32_t java_name_index
	}, ; 303
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000044, ; uint32_t type_token_id
		i32 1044; uint32_t java_name_index
	}, ; 304
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 115; uint32_t java_name_index
	}, ; 305
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ed, ; uint32_t type_token_id
		i32 844; uint32_t java_name_index
	}, ; 306
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034c, ; uint32_t type_token_id
		i32 323; uint32_t java_name_index
	}, ; 307
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001d2, ; uint32_t type_token_id
		i32 153; uint32_t java_name_index
	}, ; 308
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 817; uint32_t java_name_index
	}, ; 309
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000359, ; uint32_t type_token_id
		i32 1130; uint32_t java_name_index
	}, ; 310
	%struct.TypeMapJava {
		i32 16, ; uint32_t module_index
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 659; uint32_t java_name_index
	}, ; 311
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ee, ; uint32_t type_token_id
		i32 293; uint32_t java_name_index
	}, ; 312
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 132; uint32_t java_name_index
	}, ; 313
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200062f, ; uint32_t type_token_id
		i32 1162; uint32_t java_name_index
	}, ; 314
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f5, ; uint32_t type_token_id
		i32 849; uint32_t java_name_index
	}, ; 315
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000017, ; uint32_t type_token_id
		i32 552; uint32_t java_name_index
	}, ; 316
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 569; uint32_t java_name_index
	}, ; 317
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1271; uint32_t java_name_index
	}, ; 318
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000379, ; uint32_t type_token_id
		i32 1137; uint32_t java_name_index
	}, ; 319
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 631; uint32_t java_name_index
	}, ; 320
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1129; uint32_t java_name_index
	}, ; 321
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200001b, ; uint32_t type_token_id
		i32 554; uint32_t java_name_index
	}, ; 322
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x02000043, ; uint32_t type_token_id
		i32 1013; uint32_t java_name_index
	}, ; 323
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003d3, ; uint32_t type_token_id
		i32 1203; uint32_t java_name_index
	}, ; 324
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d3, ; uint32_t type_token_id
		i32 280; uint32_t java_name_index
	}, ; 325
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000385, ; uint32_t type_token_id
		i32 371; uint32_t java_name_index
	}, ; 326
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000347, ; uint32_t type_token_id
		i32 319; uint32_t java_name_index
	}, ; 327
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011e, ; uint32_t type_token_id
		i32 49; uint32_t java_name_index
	}, ; 328
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 249; uint32_t java_name_index
	}, ; 329
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001db, ; uint32_t type_token_id
		i32 158; uint32_t java_name_index
	}, ; 330
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200031d, ; uint32_t type_token_id
		i32 303; uint32_t java_name_index
	}, ; 331
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 236; uint32_t java_name_index
	}, ; 332
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002be, ; uint32_t type_token_id
		i32 269; uint32_t java_name_index
	}, ; 333
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200064b, ; uint32_t type_token_id
		i32 1216; uint32_t java_name_index
	}, ; 334
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020006b6, ; uint32_t type_token_id
		i32 1218; uint32_t java_name_index
	}, ; 335
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 215; uint32_t java_name_index
	}, ; 336
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000046, ; uint32_t type_token_id
		i32 1104; uint32_t java_name_index
	}, ; 337
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 240; uint32_t java_name_index
	}, ; 338
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 499; uint32_t java_name_index
	}, ; 339
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200040c, ; uint32_t type_token_id
		i32 447; uint32_t java_name_index
	}, ; 340
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 214; uint32_t java_name_index
	}, ; 341
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000403, ; uint32_t type_token_id
		i32 439; uint32_t java_name_index
	}, ; 342
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b5, ; uint32_t type_token_id
		i32 131; uint32_t java_name_index
	}, ; 343
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 192; uint32_t java_name_index
	}, ; 344
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000126, ; uint32_t type_token_id
		i32 55; uint32_t java_name_index
	}, ; 345
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1245; uint32_t java_name_index
	}, ; 346
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 780; uint32_t java_name_index
	}, ; 347
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 888; uint32_t java_name_index
	}, ; 348
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 1283; uint32_t java_name_index
	}, ; 349
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 644; uint32_t java_name_index
	}, ; 350
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 1099; uint32_t java_name_index
	}, ; 351
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1252; uint32_t java_name_index
	}, ; 352
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1064; uint32_t java_name_index
	}, ; 353
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 974; uint32_t java_name_index
	}, ; 354
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e3, ; uint32_t type_token_id
		i32 287; uint32_t java_name_index
	}, ; 355
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 637; uint32_t java_name_index
	}, ; 356
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 1051; uint32_t java_name_index
	}, ; 357
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000097, ; uint32_t type_token_id
		i32 786; uint32_t java_name_index
	}, ; 358
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000bd, ; uint32_t type_token_id
		i32 964; uint32_t java_name_index
	}, ; 359
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 1260; uint32_t java_name_index
	}, ; 360
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e9, ; uint32_t type_token_id
		i32 840; uint32_t java_name_index
	}, ; 361
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 562; uint32_t java_name_index
	}, ; 362
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200043a, ; uint32_t type_token_id
		i32 476; uint32_t java_name_index
	}, ; 363
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000190, ; uint32_t type_token_id
		i32 800; uint32_t java_name_index
	}, ; 364
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000065, ; uint32_t type_token_id
		i32 923; uint32_t java_name_index
	}, ; 365
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 400; uint32_t java_name_index
	}, ; 366
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009d, ; uint32_t type_token_id
		i32 722; uint32_t java_name_index
	}, ; 367
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 674; uint32_t java_name_index
	}, ; 368
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e2, ; uint32_t type_token_id
		i32 833; uint32_t java_name_index
	}, ; 369
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003fe, ; uint32_t type_token_id
		i32 436; uint32_t java_name_index
	}, ; 370
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 210; uint32_t java_name_index
	}, ; 371
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 1328; uint32_t java_name_index
	}, ; 372
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035d, ; uint32_t type_token_id
		i32 339; uint32_t java_name_index
	}, ; 373
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 783; uint32_t java_name_index
	}, ; 374
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 129; uint32_t java_name_index
	}, ; 375
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 695; uint32_t java_name_index
	}, ; 376
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1067; uint32_t java_name_index
	}, ; 377
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000025, ; uint32_t type_token_id
		i32 1093; uint32_t java_name_index
	}, ; 378
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 654; uint32_t java_name_index
	}, ; 379
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000355, ; uint32_t type_token_id
		i32 331; uint32_t java_name_index
	}, ; 380
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000053, ; uint32_t type_token_id
		i32 1055; uint32_t java_name_index
	}, ; 381
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x02000027, ; uint32_t type_token_id
		i32 1238; uint32_t java_name_index
	}, ; 382
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 1125; uint32_t java_name_index
	}, ; 383
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 394; uint32_t java_name_index
	}, ; 384
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 246; uint32_t java_name_index
	}, ; 385
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ce, ; uint32_t type_token_id
		i32 150; uint32_t java_name_index
	}, ; 386
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1105; uint32_t java_name_index
	}, ; 387
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000206, ; uint32_t type_token_id
		i32 188; uint32_t java_name_index
	}, ; 388
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000359, ; uint32_t type_token_id
		i32 335; uint32_t java_name_index
	}, ; 389
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 178; uint32_t java_name_index
	}, ; 390
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b5, ; uint32_t type_token_id
		i32 1181; uint32_t java_name_index
	}, ; 391
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 936; uint32_t java_name_index
	}, ; 392
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 949; uint32_t java_name_index
	}, ; 393
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b3, ; uint32_t type_token_id
		i32 263; uint32_t java_name_index
	}, ; 394
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 9; uint32_t java_name_index
	}, ; 395
	%struct.TypeMapJava {
		i32 37, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1225; uint32_t java_name_index
	}, ; 396
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 957; uint32_t java_name_index
	}, ; 397
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003a1, ; uint32_t type_token_id
		i32 387; uint32_t java_name_index
	}, ; 398
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 682; uint32_t java_name_index
	}, ; 399
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000119, ; uint32_t type_token_id
		i32 46; uint32_t java_name_index
	}, ; 400
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000384, ; uint32_t type_token_id
		i32 370; uint32_t java_name_index
	}, ; 401
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000335, ; uint32_t type_token_id
		i32 307; uint32_t java_name_index
	}, ; 402
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000471, ; uint32_t type_token_id
		i32 505; uint32_t java_name_index
	}, ; 403
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 124; uint32_t java_name_index
	}, ; 404
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000487, ; uint32_t type_token_id
		i32 523; uint32_t java_name_index
	}, ; 405
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016c, ; uint32_t type_token_id
		i32 91; uint32_t java_name_index
	}, ; 406
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000022, ; uint32_t type_token_id
		i32 1272; uint32_t java_name_index
	}, ; 407
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 1047; uint32_t java_name_index
	}, ; 408
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000e2, ; uint32_t type_token_id
		i32 16; uint32_t java_name_index
	}, ; 409
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 365; uint32_t java_name_index
	}, ; 410
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000054, ; uint32_t type_token_id
		i32 1056; uint32_t java_name_index
	}, ; 411
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000096, ; uint32_t type_token_id
		i32 1312; uint32_t java_name_index
	}, ; 412
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 941; uint32_t java_name_index
	}, ; 413
	%struct.TypeMapJava {
		i32 30, ; uint32_t module_index
		i32 u0x02000002, ; uint32_t type_token_id
		i32 1049; uint32_t java_name_index
	}, ; 414
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 179; uint32_t java_name_index
	}, ; 415
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c0, ; uint32_t type_token_id
		i32 405; uint32_t java_name_index
	}, ; 416
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1071; uint32_t java_name_index
	}, ; 417
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200014f, ; uint32_t type_token_id
		i32 74; uint32_t java_name_index
	}, ; 418
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 32; uint32_t java_name_index
	}, ; 419
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000023, ; uint32_t type_token_id
		i32 1275; uint32_t java_name_index
	}, ; 420
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 45; uint32_t java_name_index
	}, ; 421
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001cf, ; uint32_t type_token_id
		i32 151; uint32_t java_name_index
	}, ; 422
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000225, ; uint32_t type_token_id
		i32 205; uint32_t java_name_index
	}, ; 423
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1100; uint32_t java_name_index
	}, ; 424
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 676; uint32_t java_name_index
	}, ; 425
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d8, ; uint32_t type_token_id
		i32 10; uint32_t java_name_index
	}, ; 426
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200049d, ; uint32_t type_token_id
		i32 537; uint32_t java_name_index
	}, ; 427
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000090, ; uint32_t type_token_id
		i32 946; uint32_t java_name_index
	}, ; 428
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000fd, ; uint32_t type_token_id
		i32 31; uint32_t java_name_index
	}, ; 429
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 42; uint32_t java_name_index
	}, ; 430
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 898; uint32_t java_name_index
	}, ; 431
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000034, ; uint32_t type_token_id
		i32 1040; uint32_t java_name_index
	}, ; 432
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200049a, ; uint32_t type_token_id
		i32 534; uint32_t java_name_index
	}, ; 433
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000075, ; uint32_t type_token_id
		i32 934; uint32_t java_name_index
	}, ; 434
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000196, ; uint32_t type_token_id
		i32 804; uint32_t java_name_index
	}, ; 435
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 573; uint32_t java_name_index
	}, ; 436
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000358, ; uint32_t type_token_id
		i32 334; uint32_t java_name_index
	}, ; 437
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 1109; uint32_t java_name_index
	}, ; 438
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f8, ; uint32_t type_token_id
		i32 852; uint32_t java_name_index
	}, ; 439
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006f, ; uint32_t type_token_id
		i32 764; uint32_t java_name_index
	}, ; 440
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f0, ; uint32_t type_token_id
		i32 295; uint32_t java_name_index
	}, ; 441
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000c4, ; uint32_t type_token_id
		i32 788; uint32_t java_name_index
	}, ; 442
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000068, ; uint32_t type_token_id
		i32 925; uint32_t java_name_index
	}, ; 443
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000345, ; uint32_t type_token_id
		i32 317; uint32_t java_name_index
	}, ; 444
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ee, ; uint32_t type_token_id
		i32 173; uint32_t java_name_index
	}, ; 445
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 771; uint32_t java_name_index
	}, ; 446
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 699; uint32_t java_name_index
	}, ; 447
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d2, ; uint32_t type_token_id
		i32 415; uint32_t java_name_index
	}, ; 448
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 646; uint32_t java_name_index
	}, ; 449
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 750; uint32_t java_name_index
	}, ; 450
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200026c, ; uint32_t type_token_id
		i32 234; uint32_t java_name_index
	}, ; 451
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 254; uint32_t java_name_index
	}, ; 452
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 745; uint32_t java_name_index
	}, ; 453
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1178; uint32_t java_name_index
	}, ; 454
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200035c, ; uint32_t type_token_id
		i32 1131; uint32_t java_name_index
	}, ; 455
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 546; uint32_t java_name_index
	}, ; 456
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d9, ; uint32_t type_token_id
		i32 825; uint32_t java_name_index
	}, ; 457
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f0, ; uint32_t type_token_id
		i32 174; uint32_t java_name_index
	}, ; 458
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000387, ; uint32_t type_token_id
		i32 884; uint32_t java_name_index
	}, ; 459
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ab, ; uint32_t type_token_id
		i32 259; uint32_t java_name_index
	}, ; 460
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 937; uint32_t java_name_index
	}, ; 461
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 1063; uint32_t java_name_index
	}, ; 462
	%struct.TypeMapJava {
		i32 22, ; uint32_t module_index
		i32 u0x02000027, ; uint32_t type_token_id
		i32 895; uint32_t java_name_index
	}, ; 463
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001f2, ; uint32_t type_token_id
		i32 176; uint32_t java_name_index
	}, ; 464
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013f, ; uint32_t type_token_id
		i32 67; uint32_t java_name_index
	}, ; 465
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d7, ; uint32_t type_token_id
		i32 416; uint32_t java_name_index
	}, ; 466
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000373, ; uint32_t type_token_id
		i32 359; uint32_t java_name_index
	}, ; 467
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000262, ; uint32_t type_token_id
		i32 229; uint32_t java_name_index
	}, ; 468
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 703; uint32_t java_name_index
	}, ; 469
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025f, ; uint32_t type_token_id
		i32 228; uint32_t java_name_index
	}, ; 470
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1243; uint32_t java_name_index
	}, ; 471
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020005f7, ; uint32_t type_token_id
		i32 1118; uint32_t java_name_index
	}, ; 472
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200003f, ; uint32_t type_token_id
		i32 1009; uint32_t java_name_index
	}, ; 473
	%struct.TypeMapJava {
		i32 41, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1265; uint32_t java_name_index
	}, ; 474
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000251, ; uint32_t type_token_id
		i32 219; uint32_t java_name_index
	}, ; 475
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 341; uint32_t java_name_index
	}, ; 476
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 761; uint32_t java_name_index
	}, ; 477
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 1305; uint32_t java_name_index
	}, ; 478
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000399, ; uint32_t type_token_id
		i32 383; uint32_t java_name_index
	}, ; 479
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200047c, ; uint32_t type_token_id
		i32 516; uint32_t java_name_index
	}, ; 480
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000020, ; uint32_t type_token_id
		i32 558; uint32_t java_name_index
	}, ; 481
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000026, ; uint32_t type_token_id
		i32 1094; uint32_t java_name_index
	}, ; 482
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020006b3, ; uint32_t type_token_id
		i32 1133; uint32_t java_name_index
	}, ; 483
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x02000022, ; uint32_t type_token_id
		i32 891; uint32_t java_name_index
	}, ; 484
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000058, ; uint32_t type_token_id
		i32 1059; uint32_t java_name_index
	}, ; 485
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200018f, ; uint32_t type_token_id
		i32 799; uint32_t java_name_index
	}, ; 486
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034a, ; uint32_t type_token_id
		i32 321; uint32_t java_name_index
	}, ; 487
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f3, ; uint32_t type_token_id
		i32 429; uint32_t java_name_index
	}, ; 488
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200037c, ; uint32_t type_token_id
		i32 1139; uint32_t java_name_index
	}, ; 489
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200020b, ; uint32_t type_token_id
		i32 861; uint32_t java_name_index
	}, ; 490
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x0200002c, ; uint32_t type_token_id
		i32 1038; uint32_t java_name_index
	}, ; 491
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 245; uint32_t java_name_index
	}, ; 492
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200007a, ; uint32_t type_token_id
		i32 1290; uint32_t java_name_index
	}, ; 493
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 480; uint32_t java_name_index
	}, ; 494
	%struct.TypeMapJava {
		i32 15, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 658; uint32_t java_name_index
	}, ; 495
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 471; uint32_t java_name_index
	}, ; 496
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 903; uint32_t java_name_index
	}, ; 497
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 706; uint32_t java_name_index
	}, ; 498
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 967; uint32_t java_name_index
	}, ; 499
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200038f, ; uint32_t type_token_id
		i32 377; uint32_t java_name_index
	}, ; 500
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000160, ; uint32_t type_token_id
		i32 83; uint32_t java_name_index
	}, ; 501
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 1259; uint32_t java_name_index
	}, ; 502
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000063, ; uint32_t type_token_id
		i32 614; uint32_t java_name_index
	}, ; 503
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000c8, ; uint32_t type_token_id
		i32 970; uint32_t java_name_index
	}, ; 504
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000097, ; uint32_t type_token_id
		i32 1313; uint32_t java_name_index
	}, ; 505
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000069, ; uint32_t type_token_id
		i32 1070; uint32_t java_name_index
	}, ; 506
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 685; uint32_t java_name_index
	}, ; 507
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020004a3, ; uint32_t type_token_id
		i32 542; uint32_t java_name_index
	}, ; 508
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 755; uint32_t java_name_index
	}, ; 509
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200020e, ; uint32_t type_token_id
		i32 863; uint32_t java_name_index
	}, ; 510
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003da, ; uint32_t type_token_id
		i32 419; uint32_t java_name_index
	}, ; 511
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 65; uint32_t java_name_index
	}, ; 512
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000350, ; uint32_t type_token_id
		i32 327; uint32_t java_name_index
	}, ; 513
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 529; uint32_t java_name_index
	}, ; 514
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000c7, ; uint32_t type_token_id
		i32 1; uint32_t java_name_index
	}, ; 515
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000078, ; uint32_t type_token_id
		i32 1288; uint32_t java_name_index
	}, ; 516
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000431, ; uint32_t type_token_id
		i32 470; uint32_t java_name_index
	}, ; 517
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 726; uint32_t java_name_index
	}, ; 518
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000365, ; uint32_t type_token_id
		i32 347; uint32_t java_name_index
	}, ; 519
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000380, ; uint32_t type_token_id
		i32 368; uint32_t java_name_index
	}, ; 520
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 902; uint32_t java_name_index
	}, ; 521
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000067, ; uint32_t type_token_id
		i32 1069; uint32_t java_name_index
	}, ; 522
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ac, ; uint32_t type_token_id
		i32 127; uint32_t java_name_index
	}, ; 523
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e1, ; uint32_t type_token_id
		i32 832; uint32_t java_name_index
	}, ; 524
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200046d, ; uint32_t type_token_id
		i32 501; uint32_t java_name_index
	}, ; 525
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 241; uint32_t java_name_index
	}, ; 526
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000388, ; uint32_t type_token_id
		i32 885; uint32_t java_name_index
	}, ; 527
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000339, ; uint32_t type_token_id
		i32 309; uint32_t java_name_index
	}, ; 528
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 920; uint32_t java_name_index
	}, ; 529
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003de, ; uint32_t type_token_id
		i32 422; uint32_t java_name_index
	}, ; 530
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a7, ; uint32_t type_token_id
		i32 730; uint32_t java_name_index
	}, ; 531
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003dd, ; uint32_t type_token_id
		i32 1210; uint32_t java_name_index
	}, ; 532
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003d6, ; uint32_t type_token_id
		i32 1205; uint32_t java_name_index
	}, ; 533
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000227, ; uint32_t type_token_id
		i32 867; uint32_t java_name_index
	}, ; 534
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000080, ; uint32_t type_token_id
		i32 626; uint32_t java_name_index
	}, ; 535
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000409, ; uint32_t type_token_id
		i32 444; uint32_t java_name_index
	}, ; 536
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 1251; uint32_t java_name_index
	}, ; 537
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000202, ; uint32_t type_token_id
		i32 857; uint32_t java_name_index
	}, ; 538
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 994; uint32_t java_name_index
	}, ; 539
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x0200001a, ; uint32_t type_token_id
		i32 657; uint32_t java_name_index
	}, ; 540
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000056, ; uint32_t type_token_id
		i32 1058; uint32_t java_name_index
	}, ; 541
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200029a, ; uint32_t type_token_id
		i32 256; uint32_t java_name_index
	}, ; 542
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e0, ; uint32_t type_token_id
		i32 982; uint32_t java_name_index
	}, ; 543
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 1062; uint32_t java_name_index
	}, ; 544
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 1086; uint32_t java_name_index
	}, ; 545
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 1250; uint32_t java_name_index
	}, ; 546
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200007e, ; uint32_t type_token_id
		i32 1080; uint32_t java_name_index
	}, ; 547
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a5, ; uint32_t type_token_id
		i32 1325; uint32_t java_name_index
	}, ; 548
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x02000042, ; uint32_t type_token_id
		i32 1012; uint32_t java_name_index
	}, ; 549
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001b9, ; uint32_t type_token_id
		i32 135; uint32_t java_name_index
	}, ; 550
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000029, ; uint32_t type_token_id
		i32 1096; uint32_t java_name_index
	}, ; 551
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200008d, ; uint32_t type_token_id
		i32 711; uint32_t java_name_index
	}, ; 552
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 624; uint32_t java_name_index
	}, ; 553
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000245, ; uint32_t type_token_id
		i32 871; uint32_t java_name_index
	}, ; 554
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 767; uint32_t java_name_index
	}, ; 555
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 760; uint32_t java_name_index
	}, ; 556
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1029; uint32_t java_name_index
	}, ; 557
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020004a1, ; uint32_t type_token_id
		i32 540; uint32_t java_name_index
	}, ; 558
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200020d, ; uint32_t type_token_id
		i32 862; uint32_t java_name_index
	}, ; 559
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000017, ; uint32_t type_token_id
		i32 575; uint32_t java_name_index
	}, ; 560
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200037f, ; uint32_t type_token_id
		i32 1146; uint32_t java_name_index
	}, ; 561
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000253, ; uint32_t type_token_id
		i32 221; uint32_t java_name_index
	}, ; 562
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033c, ; uint32_t type_token_id
		i32 311; uint32_t java_name_index
	}, ; 563
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f2, ; uint32_t type_token_id
		i32 428; uint32_t java_name_index
	}, ; 564
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 917; uint32_t java_name_index
	}, ; 565
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000639, ; uint32_t type_token_id
		i32 1177; uint32_t java_name_index
	}, ; 566
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 687; uint32_t java_name_index
	}, ; 567
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003ba, ; uint32_t type_token_id
		i32 1186; uint32_t java_name_index
	}, ; 568
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200063c, ; uint32_t type_token_id
		i32 1191; uint32_t java_name_index
	}, ; 569
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 567; uint32_t java_name_index
	}, ; 570
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001cc, ; uint32_t type_token_id
		i32 148; uint32_t java_name_index
	}, ; 571
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200010a, ; uint32_t type_token_id
		i32 39; uint32_t java_name_index
	}, ; 572
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1026; uint32_t java_name_index
	}, ; 573
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 1084; uint32_t java_name_index
	}, ; 574
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000414, ; uint32_t type_token_id
		i32 451; uint32_t java_name_index
	}, ; 575
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000375, ; uint32_t type_token_id
		i32 360; uint32_t java_name_index
	}, ; 576
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035b, ; uint32_t type_token_id
		i32 337; uint32_t java_name_index
	}, ; 577
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000649, ; uint32_t type_token_id
		i32 1214; uint32_t java_name_index
	}, ; 578
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 482; uint32_t java_name_index
	}, ; 579
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001fd, ; uint32_t type_token_id
		i32 854; uint32_t java_name_index
	}, ; 580
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 421; uint32_t java_name_index
	}, ; 581
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 670; uint32_t java_name_index
	}, ; 582
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 713; uint32_t java_name_index
	}, ; 583
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000037, ; uint32_t type_token_id
		i32 1103; uint32_t java_name_index
	}, ; 584
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034b, ; uint32_t type_token_id
		i32 322; uint32_t java_name_index
	}, ; 585
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 691; uint32_t java_name_index
	}, ; 586
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 694; uint32_t java_name_index
	}, ; 587
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 527; uint32_t java_name_index
	}, ; 588
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 484; uint32_t java_name_index
	}, ; 589
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001b6, ; uint32_t type_token_id
		i32 814; uint32_t java_name_index
	}, ; 590
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 763; uint32_t java_name_index
	}, ; 591
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000484, ; uint32_t type_token_id
		i32 522; uint32_t java_name_index
	}, ; 592
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 564; uint32_t java_name_index
	}, ; 593
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 1124; uint32_t java_name_index
	}, ; 594
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1307; uint32_t java_name_index
	}, ; 595
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200006b, ; uint32_t type_token_id
		i32 928; uint32_t java_name_index
	}, ; 596
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e9, ; uint32_t type_token_id
		i32 168; uint32_t java_name_index
	}, ; 597
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000209, ; uint32_t type_token_id
		i32 860; uint32_t java_name_index
	}, ; 598
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000630, ; uint32_t type_token_id
		i32 1163; uint32_t java_name_index
	}, ; 599
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020004b5, ; uint32_t type_token_id
		i32 544; uint32_t java_name_index
	}, ; 600
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000099, ; uint32_t type_token_id
		i32 1315; uint32_t java_name_index
	}, ; 601
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000080, ; uint32_t type_token_id
		i32 700; uint32_t java_name_index
	}, ; 602
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 260; uint32_t java_name_index
	}, ; 603
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000344, ; uint32_t type_token_id
		i32 316; uint32_t java_name_index
	}, ; 604
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1236; uint32_t java_name_index
	}, ; 605
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 227; uint32_t java_name_index
	}, ; 606
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 599; uint32_t java_name_index
	}, ; 607
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000381, ; uint32_t type_token_id
		i32 1148; uint32_t java_name_index
	}, ; 608
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200036b, ; uint32_t type_token_id
		i32 352; uint32_t java_name_index
	}, ; 609
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 632; uint32_t java_name_index
	}, ; 610
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1249; uint32_t java_name_index
	}, ; 611
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 63; uint32_t java_name_index
	}, ; 612
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200061a, ; uint32_t type_token_id
		i32 1141; uint32_t java_name_index
	}, ; 613
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200038c, ; uint32_t type_token_id
		i32 375; uint32_t java_name_index
	}, ; 614
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000148, ; uint32_t type_token_id
		i32 71; uint32_t java_name_index
	}, ; 615
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 709; uint32_t java_name_index
	}, ; 616
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 635; uint32_t java_name_index
	}, ; 617
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 1253; uint32_t java_name_index
	}, ; 618
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 751; uint32_t java_name_index
	}, ; 619
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 102; uint32_t java_name_index
	}, ; 620
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001b0, ; uint32_t type_token_id
		i32 813; uint32_t java_name_index
	}, ; 621
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 41; uint32_t java_name_index
	}, ; 622
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1018; uint32_t java_name_index
	}, ; 623
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001cb, ; uint32_t type_token_id
		i32 147; uint32_t java_name_index
	}, ; 624
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 550; uint32_t java_name_index
	}, ; 625
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1025; uint32_t java_name_index
	}, ; 626
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 675; uint32_t java_name_index
	}, ; 627
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000155, ; uint32_t type_token_id
		i32 77; uint32_t java_name_index
	}, ; 628
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000618, ; uint32_t type_token_id
		i32 1140; uint32_t java_name_index
	}, ; 629
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 547; uint32_t java_name_index
	}, ; 630
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 1078; uint32_t java_name_index
	}, ; 631
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001dd, ; uint32_t type_token_id
		i32 159; uint32_t java_name_index
	}, ; 632
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000121, ; uint32_t type_token_id
		i32 51; uint32_t java_name_index
	}, ; 633
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003a4, ; uint32_t type_token_id
		i32 1175; uint32_t java_name_index
	}, ; 634
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200060b, ; uint32_t type_token_id
		i32 1132; uint32_t java_name_index
	}, ; 635
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200041b, ; uint32_t type_token_id
		i32 456; uint32_t java_name_index
	}, ; 636
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 768; uint32_t java_name_index
	}, ; 637
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 622; uint32_t java_name_index
	}, ; 638
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000d7, ; uint32_t type_token_id
		i32 976; uint32_t java_name_index
	}, ; 639
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 1276; uint32_t java_name_index
	}, ; 640
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000089, ; uint32_t type_token_id
		i32 708; uint32_t java_name_index
	}, ; 641
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 1042; uint32_t java_name_index
	}, ; 642
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200031a, ; uint32_t type_token_id
		i32 301; uint32_t java_name_index
	}, ; 643
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000266, ; uint32_t type_token_id
		i32 232; uint32_t java_name_index
	}, ; 644
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 1289; uint32_t java_name_index
	}, ; 645
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1201; uint32_t java_name_index
	}, ; 646
	%struct.TypeMapJava {
		i32 16, ; uint32_t module_index
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 660; uint32_t java_name_index
	}, ; 647
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000df, ; uint32_t type_token_id
		i32 14; uint32_t java_name_index
	}, ; 648
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ab, ; uint32_t type_token_id
		i32 126; uint32_t java_name_index
	}, ; 649
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 776; uint32_t java_name_index
	}, ; 650
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200038a, ; uint32_t type_token_id
		i32 373; uint32_t java_name_index
	}, ; 651
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 753; uint32_t java_name_index
	}, ; 652
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000188, ; uint32_t type_token_id
		i32 111; uint32_t java_name_index
	}, ; 653
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000201, ; uint32_t type_token_id
		i32 185; uint32_t java_name_index
	}, ; 654
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 797; uint32_t java_name_index
	}, ; 655
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f7, ; uint32_t type_token_id
		i32 851; uint32_t java_name_index
	}, ; 656
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000453, ; uint32_t type_token_id
		i32 487; uint32_t java_name_index
	}, ; 657
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 894; uint32_t java_name_index
	}, ; 658
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ba, ; uint32_t type_token_id
		i32 266; uint32_t java_name_index
	}, ; 659
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 448; uint32_t java_name_index
	}, ; 660
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003c2, ; uint32_t type_token_id
		i32 1194; uint32_t java_name_index
	}, ; 661
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200040b, ; uint32_t type_token_id
		i32 446; uint32_t java_name_index
	}, ; 662
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 716; uint32_t java_name_index
	}, ; 663
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000ab, ; uint32_t type_token_id
		i32 1330; uint32_t java_name_index
	}, ; 664
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 1036; uint32_t java_name_index
	}, ; 665
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200047f, ; uint32_t type_token_id
		i32 518; uint32_t java_name_index
	}, ; 666
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 673; uint32_t java_name_index
	}, ; 667
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000254, ; uint32_t type_token_id
		i32 222; uint32_t java_name_index
	}, ; 668
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 645; uint32_t java_name_index
	}, ; 669
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000371, ; uint32_t type_token_id
		i32 357; uint32_t java_name_index
	}, ; 670
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000364, ; uint32_t type_token_id
		i32 346; uint32_t java_name_index
	}, ; 671
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 272; uint32_t java_name_index
	}, ; 672
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 758; uint32_t java_name_index
	}, ; 673
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e5, ; uint32_t type_token_id
		i32 836; uint32_t java_name_index
	}, ; 674
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000083, ; uint32_t type_token_id
		i32 939; uint32_t java_name_index
	}, ; 675
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 689; uint32_t java_name_index
	}, ; 676
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001bf, ; uint32_t type_token_id
		i32 140; uint32_t java_name_index
	}, ; 677
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200037d, ; uint32_t type_token_id
		i32 883; uint32_t java_name_index
	}, ; 678
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1242; uint32_t java_name_index
	}, ; 679
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000099, ; uint32_t type_token_id
		i32 718; uint32_t java_name_index
	}, ; 680
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 1318; uint32_t java_name_index
	}, ; 681
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 962; uint32_t java_name_index
	}, ; 682
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 363; uint32_t java_name_index
	}, ; 683
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001eb, ; uint32_t type_token_id
		i32 842; uint32_t java_name_index
	}, ; 684
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000189, ; uint32_t type_token_id
		i32 112; uint32_t java_name_index
	}, ; 685
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d1, ; uint32_t type_token_id
		i32 278; uint32_t java_name_index
	}, ; 686
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 510; uint32_t java_name_index
	}, ; 687
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200038b, ; uint32_t type_token_id
		i32 374; uint32_t java_name_index
	}, ; 688
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002bf, ; uint32_t type_token_id
		i32 270; uint32_t java_name_index
	}, ; 689
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 587; uint32_t java_name_index
	}, ; 690
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 142; uint32_t java_name_index
	}, ; 691
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000066, ; uint32_t type_token_id
		i32 688; uint32_t java_name_index
	}, ; 692
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000388, ; uint32_t type_token_id
		i32 1158; uint32_t java_name_index
	}, ; 693
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200004b, ; uint32_t type_token_id
		i32 1106; uint32_t java_name_index
	}, ; 694
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000057, ; uint32_t type_token_id
		i32 605; uint32_t java_name_index
	}, ; 695
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1074; uint32_t java_name_index
	}, ; 696
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200047b, ; uint32_t type_token_id
		i32 515; uint32_t java_name_index
	}, ; 697
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ff, ; uint32_t type_token_id
		i32 855; uint32_t java_name_index
	}, ; 698
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020002fa, ; uint32_t type_token_id
		i32 874; uint32_t java_name_index
	}, ; 699
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200042e, ; uint32_t type_token_id
		i32 468; uint32_t java_name_index
	}, ; 700
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000077, ; uint32_t type_token_id
		i32 1287; uint32_t java_name_index
	}, ; 701
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001dd, ; uint32_t type_token_id
		i32 829; uint32_t java_name_index
	}, ; 702
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000382, ; uint32_t type_token_id
		i32 1149; uint32_t java_name_index
	}, ; 703
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1035; uint32_t java_name_index
	}, ; 704
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1200; uint32_t java_name_index
	}, ; 705
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b4, ; uint32_t type_token_id
		i32 264; uint32_t java_name_index
	}, ; 706
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 834; uint32_t java_name_index
	}, ; 707
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e1, ; uint32_t type_token_id
		i32 983; uint32_t java_name_index
	}, ; 708
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 18; uint32_t java_name_index
	}, ; 709
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000470, ; uint32_t type_token_id
		i32 504; uint32_t java_name_index
	}, ; 710
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000081, ; uint32_t type_token_id
		i32 773; uint32_t java_name_index
	}, ; 711
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 427; uint32_t java_name_index
	}, ; 712
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000049, ; uint32_t type_token_id
		i32 639; uint32_t java_name_index
	}, ; 713
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f6, ; uint32_t type_token_id
		i32 850; uint32_t java_name_index
	}, ; 714
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000041, ; uint32_t type_token_id
		i32 663; uint32_t java_name_index
	}, ; 715
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 913; uint32_t java_name_index
	}, ; 716
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 606; uint32_t java_name_index
	}, ; 717
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016a, ; uint32_t type_token_id
		i32 89; uint32_t java_name_index
	}, ; 718
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 929; uint32_t java_name_index
	}, ; 719
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 490; uint32_t java_name_index
	}, ; 720
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000a4, ; uint32_t type_token_id
		i32 954; uint32_t java_name_index
	}, ; 721
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c4, ; uint32_t type_token_id
		i32 408; uint32_t java_name_index
	}, ; 722
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 1061; uint32_t java_name_index
	}, ; 723
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 593; uint32_t java_name_index
	}, ; 724
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 1060; uint32_t java_name_index
	}, ; 725
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 782; uint32_t java_name_index
	}, ; 726
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200061c, ; uint32_t type_token_id
		i32 1145; uint32_t java_name_index
	}, ; 727
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000339, ; uint32_t type_token_id
		i32 1116; uint32_t java_name_index
	}, ; 728
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000042, ; uint32_t type_token_id
		i32 664; uint32_t java_name_index
	}, ; 729
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001c2, ; uint32_t type_token_id
		i32 816; uint32_t java_name_index
	}, ; 730
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200025a, ; uint32_t type_token_id
		i32 226; uint32_t java_name_index
	}, ; 731
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 1006; uint32_t java_name_index
	}, ; 732
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x02000031, ; uint32_t type_token_id
		i32 1030; uint32_t java_name_index
	}, ; 733
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002a2, ; uint32_t type_token_id
		i32 257; uint32_t java_name_index
	}, ; 734
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 123; uint32_t java_name_index
	}, ; 735
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003a0, ; uint32_t type_token_id
		i32 1174; uint32_t java_name_index
	}, ; 736
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000372, ; uint32_t type_token_id
		i32 880; uint32_t java_name_index
	}, ; 737
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 692; uint32_t java_name_index
	}, ; 738
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1164; uint32_t java_name_index
	}, ; 739
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 485; uint32_t java_name_index
	}, ; 740
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000055, ; uint32_t type_token_id
		i32 603; uint32_t java_name_index
	}, ; 741
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200032a, ; uint32_t type_token_id
		i32 305; uint32_t java_name_index
	}, ; 742
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000365, ; uint32_t type_token_id
		i32 879; uint32_t java_name_index
	}, ; 743
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001bc, ; uint32_t type_token_id
		i32 138; uint32_t java_name_index
	}, ; 744
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 248; uint32_t java_name_index
	}, ; 745
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 609; uint32_t java_name_index
	}, ; 746
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000083, ; uint32_t type_token_id
		i32 628; uint32_t java_name_index
	}, ; 747
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000483, ; uint32_t type_token_id
		i32 521; uint32_t java_name_index
	}, ; 748
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 789; uint32_t java_name_index
	}, ; 749
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000481, ; uint32_t type_token_id
		i32 519; uint32_t java_name_index
	}, ; 750
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1261; uint32_t java_name_index
	}, ; 751
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000021, ; uint32_t type_token_id
		i32 559; uint32_t java_name_index
	}, ; 752
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 793; uint32_t java_name_index
	}, ; 753
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200015c, ; uint32_t type_token_id
		i32 80; uint32_t java_name_index
	}, ; 754
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000063, ; uint32_t type_token_id
		i32 643; uint32_t java_name_index
	}, ; 755
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 494; uint32_t java_name_index
	}, ; 756
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003e3, ; uint32_t type_token_id
		i32 425; uint32_t java_name_index
	}, ; 757
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ca, ; uint32_t type_token_id
		i32 146; uint32_t java_name_index
	}, ; 758
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200019b, ; uint32_t type_token_id
		i32 809; uint32_t java_name_index
	}, ; 759
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000355, ; uint32_t type_token_id
		i32 1128; uint32_t java_name_index
	}, ; 760
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034e, ; uint32_t type_token_id
		i32 325; uint32_t java_name_index
	}, ; 761
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000ad, ; uint32_t type_token_id
		i32 958; uint32_t java_name_index
	}, ; 762
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200049f, ; uint32_t type_token_id
		i32 538; uint32_t java_name_index
	}, ; 763
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003a4, ; uint32_t type_token_id
		i32 389; uint32_t java_name_index
	}, ; 764
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 973; uint32_t java_name_index
	}, ; 765
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 1241; uint32_t java_name_index
	}, ; 766
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 87; uint32_t java_name_index
	}, ; 767
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000367, ; uint32_t type_token_id
		i32 349; uint32_t java_name_index
	}, ; 768
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000057, ; uint32_t type_token_id
		i32 680; uint32_t java_name_index
	}, ; 769
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d5, ; uint32_t type_token_id
		i32 821; uint32_t java_name_index
	}, ; 770
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003c1, ; uint32_t type_token_id
		i32 1193; uint32_t java_name_index
	}, ; 771
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200005d, ; uint32_t type_token_id
		i32 683; uint32_t java_name_index
	}, ; 772
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 590; uint32_t java_name_index
	}, ; 773
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000475, ; uint32_t type_token_id
		i32 509; uint32_t java_name_index
	}, ; 774
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 310; uint32_t java_name_index
	}, ; 775
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000061, ; uint32_t type_token_id
		i32 919; uint32_t java_name_index
	}, ; 776
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 1014; uint32_t java_name_index
	}, ; 777
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 143; uint32_t java_name_index
	}, ; 778
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e4, ; uint32_t type_token_id
		i32 164; uint32_t java_name_index
	}, ; 779
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 1268; uint32_t java_name_index
	}, ; 780
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000391, ; uint32_t type_token_id
		i32 378; uint32_t java_name_index
	}, ; 781
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000070, ; uint32_t type_token_id
		i32 1280; uint32_t java_name_index
	}, ; 782
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c3, ; uint32_t type_token_id
		i32 407; uint32_t java_name_index
	}, ; 783
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200005f, ; uint32_t type_token_id
		i32 611; uint32_t java_name_index
	}, ; 784
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200030a, ; uint32_t type_token_id
		i32 297; uint32_t java_name_index
	}, ; 785
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000428, ; uint32_t type_token_id
		i32 463; uint32_t java_name_index
	}, ; 786
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001df, ; uint32_t type_token_id
		i32 830; uint32_t java_name_index
	}, ; 787
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 181; uint32_t java_name_index
	}, ; 788
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000429, ; uint32_t type_token_id
		i32 464; uint32_t java_name_index
	}, ; 789
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 1300; uint32_t java_name_index
	}, ; 790
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x02000039, ; uint32_t type_token_id
		i32 1005; uint32_t java_name_index
	}, ; 791
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 572; uint32_t java_name_index
	}, ; 792
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001d3, ; uint32_t type_token_id
		i32 819; uint32_t java_name_index
	}, ; 793
	%struct.TypeMapJava {
		i32 36, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1223; uint32_t java_name_index
	}, ; 794
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1168; uint32_t java_name_index
	}, ; 795
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003cf, ; uint32_t type_token_id
		i32 412; uint32_t java_name_index
	}, ; 796
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 578; uint32_t java_name_index
	}, ; 797
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002c5, ; uint32_t type_token_id
		i32 273; uint32_t java_name_index
	}, ; 798
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 122; uint32_t java_name_index
	}, ; 799
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e4, ; uint32_t type_token_id
		i32 985; uint32_t java_name_index
	}, ; 800
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 493; uint32_t java_name_index
	}, ; 801
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 118; uint32_t java_name_index
	}, ; 802
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1232; uint32_t java_name_index
	}, ; 803
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 92; uint32_t java_name_index
	}, ; 804
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000264, ; uint32_t type_token_id
		i32 231; uint32_t java_name_index
	}, ; 805
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 1123; uint32_t java_name_index
	}, ; 806
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000408, ; uint32_t type_token_id
		i32 443; uint32_t java_name_index
	}, ; 807
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035a, ; uint32_t type_token_id
		i32 336; uint32_t java_name_index
	}, ; 808
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200019a, ; uint32_t type_token_id
		i32 808; uint32_t java_name_index
	}, ; 809
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000027, ; uint32_t type_token_id
		i32 1095; uint32_t java_name_index
	}, ; 810
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200042b, ; uint32_t type_token_id
		i32 466; uint32_t java_name_index
	}, ; 811
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000086, ; uint32_t type_token_id
		i32 705; uint32_t java_name_index
	}, ; 812
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200023b, ; uint32_t type_token_id
		i32 216; uint32_t java_name_index
	}, ; 813
	%struct.TypeMapJava {
		i32 24, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 999; uint32_t java_name_index
	}, ; 814
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001dc, ; uint32_t type_token_id
		i32 828; uint32_t java_name_index
	}, ; 815
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200049c, ; uint32_t type_token_id
		i32 536; uint32_t java_name_index
	}, ; 816
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000f, ; uint32_t type_token_id
		i32 598; uint32_t java_name_index
	}, ; 817
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 1010; uint32_t java_name_index
	}, ; 818
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000404, ; uint32_t type_token_id
		i32 440; uint32_t java_name_index
	}, ; 819
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000627, ; uint32_t type_token_id
		i32 1157; uint32_t java_name_index
	}, ; 820
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1102; uint32_t java_name_index
	}, ; 821
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000082, ; uint32_t type_token_id
		i32 702; uint32_t java_name_index
	}, ; 822
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200020a, ; uint32_t type_token_id
		i32 191; uint32_t java_name_index
	}, ; 823
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 577; uint32_t java_name_index
	}, ; 824
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000175, ; uint32_t type_token_id
		i32 97; uint32_t java_name_index
	}, ; 825
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 196; uint32_t java_name_index
	}, ; 826
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000050, ; uint32_t type_token_id
		i32 752; uint32_t java_name_index
	}, ; 827
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000011, ; uint32_t type_token_id
		i32 548; uint32_t java_name_index
	}, ; 828
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000073, ; uint32_t type_token_id
		i32 933; uint32_t java_name_index
	}, ; 829
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200036f, ; uint32_t type_token_id
		i32 355; uint32_t java_name_index
	}, ; 830
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200004c, ; uint32_t type_token_id
		i32 748; uint32_t java_name_index
	}, ; 831
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1226; uint32_t java_name_index
	}, ; 832
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 785; uint32_t java_name_index
	}, ; 833
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200037e, ; uint32_t type_token_id
		i32 1143; uint32_t java_name_index
	}, ; 834
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000176, ; uint32_t type_token_id
		i32 98; uint32_t java_name_index
	}, ; 835
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000352, ; uint32_t type_token_id
		i32 329; uint32_t java_name_index
	}, ; 836
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 597; uint32_t java_name_index
	}, ; 837
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 662; uint32_t java_name_index
	}, ; 838
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 202; uint32_t java_name_index
	}, ; 839
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e6, ; uint32_t type_token_id
		i32 166; uint32_t java_name_index
	}, ; 840
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 584; uint32_t java_name_index
	}, ; 841
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000042, ; uint32_t type_token_id
		i32 739; uint32_t java_name_index
	}, ; 842
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002b7, ; uint32_t type_token_id
		i32 265; uint32_t java_name_index
	}, ; 843
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 19; uint32_t java_name_index
	}, ; 844
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 762; uint32_t java_name_index
	}, ; 845
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003e4, ; uint32_t type_token_id
		i32 1221; uint32_t java_name_index
	}, ; 846
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 586; uint32_t java_name_index
	}, ; 847
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d9, ; uint32_t type_token_id
		i32 11; uint32_t java_name_index
	}, ; 848
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 3; uint32_t java_name_index
	}, ; 849
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000052, ; uint32_t type_token_id
		i32 906; uint32_t java_name_index
	}, ; 850
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 27; uint32_t java_name_index
	}, ; 851
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x02000029, ; uint32_t type_token_id
		i32 1240; uint32_t java_name_index
	}, ; 852
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 772; uint32_t java_name_index
	}, ; 853
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200039e, ; uint32_t type_token_id
		i32 1172; uint32_t java_name_index
	}, ; 854
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200006e, ; uint32_t type_token_id
		i32 1073; uint32_t java_name_index
	}, ; 855
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000434, ; uint32_t type_token_id
		i32 472; uint32_t java_name_index
	}, ; 856
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 399; uint32_t java_name_index
	}, ; 857
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020003d3, ; uint32_t type_token_id
		i32 887; uint32_t java_name_index
	}, ; 858
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000140, ; uint32_t type_token_id
		i32 68; uint32_t java_name_index
	}, ; 859
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 642; uint32_t java_name_index
	}, ; 860
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000380, ; uint32_t type_token_id
		i32 1147; uint32_t java_name_index
	}, ; 861
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000018, ; uint32_t type_token_id
		i32 576; uint32_t java_name_index
	}, ; 862
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000406, ; uint32_t type_token_id
		i32 442; uint32_t java_name_index
	}, ; 863
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000351, ; uint32_t type_token_id
		i32 328; uint32_t java_name_index
	}, ; 864
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1166; uint32_t java_name_index
	}, ; 865
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 125; uint32_t java_name_index
	}, ; 866
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200041e, ; uint32_t type_token_id
		i32 458; uint32_t java_name_index
	}, ; 867
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 889; uint32_t java_name_index
	}, ; 868
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x0200000c, ; uint32_t type_token_id
		i32 596; uint32_t java_name_index
	}, ; 869
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001b7, ; uint32_t type_token_id
		i32 815; uint32_t java_name_index
	}, ; 870
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f0, ; uint32_t type_token_id
		i32 24; uint32_t java_name_index
	}, ; 871
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 953; uint32_t java_name_index
	}, ; 872
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000056, ; uint32_t type_token_id
		i32 604; uint32_t java_name_index
	}, ; 873
	%struct.TypeMapJava {
		i32 22, ; uint32_t module_index
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 897; uint32_t java_name_index
	}, ; 874
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035e, ; uint32_t type_token_id
		i32 340; uint32_t java_name_index
	}, ; 875
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1082; uint32_t java_name_index
	}, ; 876
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 610; uint32_t java_name_index
	}, ; 877
	%struct.TypeMapJava {
		i32 18, ; uint32_t module_index
		i32 u0x02000015, ; uint32_t type_token_id
		i32 732; uint32_t java_name_index
	}, ; 878
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200047d, ; uint32_t type_token_id
		i32 517; uint32_t java_name_index
	}, ; 879
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000334, ; uint32_t type_token_id
		i32 306; uint32_t java_name_index
	}, ; 880
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200035c, ; uint32_t type_token_id
		i32 338; uint32_t java_name_index
	}, ; 881
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200033f, ; uint32_t type_token_id
		i32 312; uint32_t java_name_index
	}, ; 882
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 1066; uint32_t java_name_index
	}, ; 883
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000071, ; uint32_t type_token_id
		i32 766; uint32_t java_name_index
	}, ; 884
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000495, ; uint32_t type_token_id
		i32 530; uint32_t java_name_index
	}, ; 885
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 1041; uint32_t java_name_index
	}, ; 886
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000400, ; uint32_t type_token_id
		i32 437; uint32_t java_name_index
	}, ; 887
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000080, ; uint32_t type_token_id
		i32 1295; uint32_t java_name_index
	}, ; 888
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000213, ; uint32_t type_token_id
		i32 865; uint32_t java_name_index
	}, ; 889
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 915; uint32_t java_name_index
	}, ; 890
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001e8, ; uint32_t type_token_id
		i32 839; uint32_t java_name_index
	}, ; 891
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000040, ; uint32_t type_token_id
		i32 1043; uint32_t java_name_index
	}, ; 892
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 940; uint32_t java_name_index
	}, ; 893
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020002fb, ; uint32_t type_token_id
		i32 875; uint32_t java_name_index
	}, ; 894
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 570; uint32_t java_name_index
	}, ; 895
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000053, ; uint32_t type_token_id
		i32 907; uint32_t java_name_index
	}, ; 896
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000037, ; uint32_t type_token_id
		i32 734; uint32_t java_name_index
	}, ; 897
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 731; uint32_t java_name_index
	}, ; 898
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000055, ; uint32_t type_token_id
		i32 909; uint32_t java_name_index
	}, ; 899
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000299, ; uint32_t type_token_id
		i32 255; uint32_t java_name_index
	}, ; 900
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000477, ; uint32_t type_token_id
		i32 511; uint32_t java_name_index
	}, ; 901
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000087, ; uint32_t type_token_id
		i32 777; uint32_t java_name_index
	}, ; 902
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 613; uint32_t java_name_index
	}, ; 903
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000023, ; uint32_t type_token_id
		i32 583; uint32_t java_name_index
	}, ; 904
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000474, ; uint32_t type_token_id
		i32 508; uint32_t java_name_index
	}, ; 905
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 289; uint32_t java_name_index
	}, ; 906
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000062, ; uint32_t type_token_id
		i32 686; uint32_t java_name_index
	}, ; 907
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000ac, ; uint32_t type_token_id
		i32 1331; uint32_t java_name_index
	}, ; 908
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1227; uint32_t java_name_index
	}, ; 909
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000216, ; uint32_t type_token_id
		i32 866; uint32_t java_name_index
	}, ; 910
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 1072; uint32_t java_name_index
	}, ; 911
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 636; uint32_t java_name_index
	}, ; 912
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 580; uint32_t java_name_index
	}, ; 913
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000084, ; uint32_t type_token_id
		i32 775; uint32_t java_name_index
	}, ; 914
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 729; uint32_t java_name_index
	}, ; 915
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000122, ; uint32_t type_token_id
		i32 52; uint32_t java_name_index
	}, ; 916
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 652; uint32_t java_name_index
	}, ; 917
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000219, ; uint32_t type_token_id
		i32 197; uint32_t java_name_index
	}, ; 918
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000186, ; uint32_t type_token_id
		i32 109; uint32_t java_name_index
	}, ; 919
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000360, ; uint32_t type_token_id
		i32 342; uint32_t java_name_index
	}, ; 920
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 392; uint32_t java_name_index
	}, ; 921
	%struct.TypeMapJava {
		i32 41, ; uint32_t module_index
		i32 u0x02000016, ; uint32_t type_token_id
		i32 1264; uint32_t java_name_index
	}, ; 922
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 0; uint32_t java_name_index
	}, ; 923
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1263; uint32_t java_name_index
	}, ; 924
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200023f, ; uint32_t type_token_id
		i32 218; uint32_t java_name_index
	}, ; 925
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 935; uint32_t java_name_index
	}, ; 926
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ea, ; uint32_t type_token_id
		i32 841; uint32_t java_name_index
	}, ; 927
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034d, ; uint32_t type_token_id
		i32 324; uint32_t java_name_index
	}, ; 928
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200061b, ; uint32_t type_token_id
		i32 1144; uint32_t java_name_index
	}, ; 929
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 648; uint32_t java_name_index
	}, ; 930
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000422, ; uint32_t type_token_id
		i32 460; uint32_t java_name_index
	}, ; 931
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002cf, ; uint32_t type_token_id
		i32 276; uint32_t java_name_index
	}, ; 932
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 37; uint32_t java_name_index
	}, ; 933
	%struct.TypeMapJava {
		i32 41, ; uint32_t module_index
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 1266; uint32_t java_name_index
	}, ; 934
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200007b, ; uint32_t type_token_id
		i32 1291; uint32_t java_name_index
	}, ; 935
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200012b, ; uint32_t type_token_id
		i32 57; uint32_t java_name_index
	}, ; 936
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000081, ; uint32_t type_token_id
		i32 701; uint32_t java_name_index
	}, ; 937
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 589; uint32_t java_name_index
	}, ; 938
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ba, ; uint32_t type_token_id
		i32 136; uint32_t java_name_index
	}, ; 939
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200004f, ; uint32_t type_token_id
		i32 904; uint32_t java_name_index
	}, ; 940
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000231, ; uint32_t type_token_id
		i32 211; uint32_t java_name_index
	}, ; 941
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003bc, ; uint32_t type_token_id
		i32 403; uint32_t java_name_index
	}, ; 942
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 790; uint32_t java_name_index
	}, ; 943
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 1039; uint32_t java_name_index
	}, ; 944
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200019e, ; uint32_t type_token_id
		i32 811; uint32_t java_name_index
	}, ; 945
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003ce, ; uint32_t type_token_id
		i32 1198; uint32_t java_name_index
	}, ; 946
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200034c, ; uint32_t type_token_id
		i32 1122; uint32_t java_name_index
	}, ; 947
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f7, ; uint32_t type_token_id
		i32 432; uint32_t java_name_index
	}, ; 948
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x02000017, ; uint32_t type_token_id
		i32 1256; uint32_t java_name_index
	}, ; 949
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000257, ; uint32_t type_token_id
		i32 224; uint32_t java_name_index
	}, ; 950
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000222, ; uint32_t type_token_id
		i32 203; uint32_t java_name_index
	}, ; 951
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200019c, ; uint32_t type_token_id
		i32 810; uint32_t java_name_index
	}, ; 952
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200021a, ; uint32_t type_token_id
		i32 198; uint32_t java_name_index
	}, ; 953
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020005fd, ; uint32_t type_token_id
		i32 1119; uint32_t java_name_index
	}, ; 954
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 619; uint32_t java_name_index
	}, ; 955
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020006bf, ; uint32_t type_token_id
		i32 1134; uint32_t java_name_index
	}, ; 956
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 990; uint32_t java_name_index
	}, ; 957
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1292; uint32_t java_name_index
	}, ; 958
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000a8, ; uint32_t type_token_id
		i32 956; uint32_t java_name_index
	}, ; 959
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 21; uint32_t java_name_index
	}, ; 960
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000016, ; uint32_t type_token_id
		i32 574; uint32_t java_name_index
	}, ; 961
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 630; uint32_t java_name_index
	}, ; 962
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x02000020, ; uint32_t type_token_id
		i32 1234; uint32_t java_name_index
	}, ; 963
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200006d, ; uint32_t type_token_id
		i32 1278; uint32_t java_name_index
	}, ; 964
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200014e, ; uint32_t type_token_id
		i32 73; uint32_t java_name_index
	}, ; 965
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200006c, ; uint32_t type_token_id
		i32 621; uint32_t java_name_index
	}, ; 966
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000200, ; uint32_t type_token_id
		i32 184; uint32_t java_name_index
	}, ; 967
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ae, ; uint32_t type_token_id
		i32 128; uint32_t java_name_index
	}, ; 968
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200017e, ; uint32_t type_token_id
		i32 104; uint32_t java_name_index
	}, ; 969
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011c, ; uint32_t type_token_id
		i32 48; uint32_t java_name_index
	}, ; 970
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000051, ; uint32_t type_token_id
		i32 1054; uint32_t java_name_index
	}, ; 971
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x0200004a, ; uint32_t type_token_id
		i32 640; uint32_t java_name_index
	}, ; 972
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 723; uint32_t java_name_index
	}, ; 973
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 1282; uint32_t java_name_index
	}, ; 974
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000052, ; uint32_t type_token_id
		i32 677; uint32_t java_name_index
	}, ; 975
	%struct.TypeMapJava {
		i32 14, ; uint32_t module_index
		i32 u0x02000019, ; uint32_t type_token_id
		i32 656; uint32_t java_name_index
	}, ; 976
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000144, ; uint32_t type_token_id
		i32 70; uint32_t java_name_index
	}, ; 977
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000479, ; uint32_t type_token_id
		i32 513; uint32_t java_name_index
	}, ; 978
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000349, ; uint32_t type_token_id
		i32 320; uint32_t java_name_index
	}, ; 979
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000029, ; uint32_t type_token_id
		i32 563; uint32_t java_name_index
	}, ; 980
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000081, ; uint32_t type_token_id
		i32 627; uint32_t java_name_index
	}, ; 981
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 93; uint32_t java_name_index
	}, ; 982
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000472, ; uint32_t type_token_id
		i32 506; uint32_t java_name_index
	}, ; 983
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000054, ; uint32_t type_token_id
		i32 908; uint32_t java_name_index
	}, ; 984
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a2, ; uint32_t type_token_id
		i32 727; uint32_t java_name_index
	}, ; 985
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000646, ; uint32_t type_token_id
		i32 1211; uint32_t java_name_index
	}, ; 986
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000010, ; uint32_t type_token_id
		i32 568; uint32_t java_name_index
	}, ; 987
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000072, ; uint32_t type_token_id
		i32 932; uint32_t java_name_index
	}, ; 988
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e1, ; uint32_t type_token_id
		i32 285; uint32_t java_name_index
	}, ; 989
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000392, ; uint32_t type_token_id
		i32 379; uint32_t java_name_index
	}, ; 990
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000337, ; uint32_t type_token_id
		i32 308; uint32_t java_name_index
	}, ; 991
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009a, ; uint32_t type_token_id
		i32 1316; uint32_t java_name_index
	}, ; 992
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200017a, ; uint32_t type_token_id
		i32 101; uint32_t java_name_index
	}, ; 993
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 981; uint32_t java_name_index
	}, ; 994
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 244; uint32_t java_name_index
	}, ; 995
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000482, ; uint32_t type_token_id
		i32 520; uint32_t java_name_index
	}, ; 996
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 250; uint32_t java_name_index
	}, ; 997
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000d6, ; uint32_t type_token_id
		i32 975; uint32_t java_name_index
	}, ; 998
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 633; uint32_t java_name_index
	}, ; 999
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000071, ; uint32_t type_token_id
		i32 1281; uint32_t java_name_index
	}, ; 1000
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000050, ; uint32_t type_token_id
		i32 1110; uint32_t java_name_index
	}, ; 1001
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001da, ; uint32_t type_token_id
		i32 826; uint32_t java_name_index
	}, ; 1002
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200048a, ; uint32_t type_token_id
		i32 525; uint32_t java_name_index
	}, ; 1003
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1231; uint32_t java_name_index
	}, ; 1004
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 1262; uint32_t java_name_index
	}, ; 1005
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000370, ; uint32_t type_token_id
		i32 356; uint32_t java_name_index
	}, ; 1006
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001ec, ; uint32_t type_token_id
		i32 843; uint32_t java_name_index
	}, ; 1007
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1235; uint32_t java_name_index
	}, ; 1008
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 56; uint32_t java_name_index
	}, ; 1009
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000044, ; uint32_t type_token_id
		i32 741; uint32_t java_name_index
	}, ; 1010
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000ae, ; uint32_t type_token_id
		i32 1332; uint32_t java_name_index
	}, ; 1011
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000e7, ; uint32_t type_token_id
		i32 987; uint32_t java_name_index
	}, ; 1012
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000192, ; uint32_t type_token_id
		i32 801; uint32_t java_name_index
	}, ; 1013
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 528; uint32_t java_name_index
	}, ; 1014
	%struct.TypeMapJava {
		i32 10, ; uint32_t module_index
		i32 u0x02000079, ; uint32_t type_token_id
		i32 634; uint32_t java_name_index
	}, ; 1015
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000151, ; uint32_t type_token_id
		i32 75; uint32_t java_name_index
	}, ; 1016
	%struct.TypeMapJava {
		i32 37, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 1224; uint32_t java_name_index
	}, ; 1017
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200013e, ; uint32_t type_token_id
		i32 66; uint32_t java_name_index
	}, ; 1018
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000384, ; uint32_t type_token_id
		i32 1151; uint32_t java_name_index
	}, ; 1019
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200035f, ; uint32_t type_token_id
		i32 878; uint32_t java_name_index
	}, ; 1020
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 486; uint32_t java_name_index
	}, ; 1021
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000133, ; uint32_t type_token_id
		i32 61; uint32_t java_name_index
	}, ; 1022
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200064c, ; uint32_t type_token_id
		i32 1217; uint32_t java_name_index
	}, ; 1023
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x0200001c, ; uint32_t type_token_id
		i32 555; uint32_t java_name_index
	}, ; 1024
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002f1, ; uint32_t type_token_id
		i32 296; uint32_t java_name_index
	}, ; 1025
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 759; uint32_t java_name_index
	}, ; 1026
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200038b, ; uint32_t type_token_id
		i32 1160; uint32_t java_name_index
	}, ; 1027
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000628, ; uint32_t type_token_id
		i32 1159; uint32_t java_name_index
	}, ; 1028
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ae, ; uint32_t type_token_id
		i32 261; uint32_t java_name_index
	}, ; 1029
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000046, ; uint32_t type_token_id
		i32 743; uint32_t java_name_index
	}, ; 1030
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 942; uint32_t java_name_index
	}, ; 1031
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ec, ; uint32_t type_token_id
		i32 171; uint32_t java_name_index
	}, ; 1032
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200017f, ; uint32_t type_token_id
		i32 105; uint32_t java_name_index
	}, ; 1033
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200046b, ; uint32_t type_token_id
		i32 500; uint32_t java_name_index
	}, ; 1034
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200030f, ; uint32_t type_token_id
		i32 299; uint32_t java_name_index
	}, ; 1035
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000004, ; uint32_t type_token_id
		i32 1257; uint32_t java_name_index
	}, ; 1036
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 204; uint32_t java_name_index
	}, ; 1037
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 625; uint32_t java_name_index
	}, ; 1038
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 247; uint32_t java_name_index
	}, ; 1039
	%struct.TypeMapJava {
		i32 0, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 549; uint32_t java_name_index
	}, ; 1040
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x0200000e, ; uint32_t type_token_id
		i32 1277; uint32_t java_name_index
	}, ; 1041
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003c4, ; uint32_t type_token_id
		i32 1196; uint32_t java_name_index
	}, ; 1042
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000024, ; uint32_t type_token_id
		i32 1092; uint32_t java_name_index
	}, ; 1043
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 1088; uint32_t java_name_index
	}, ; 1044
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003db, ; uint32_t type_token_id
		i32 420; uint32_t java_name_index
	}, ; 1045
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ca, ; uint32_t type_token_id
		i32 274; uint32_t java_name_index
	}, ; 1046
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d1, ; uint32_t type_token_id
		i32 414; uint32_t java_name_index
	}, ; 1047
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000094, ; uint32_t type_token_id
		i32 1310; uint32_t java_name_index
	}, ; 1048
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 1294; uint32_t java_name_index
	}, ; 1049
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1052; uint32_t java_name_index
	}, ; 1050
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 242; uint32_t java_name_index
	}, ; 1051
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200021d, ; uint32_t type_token_id
		i32 201; uint32_t java_name_index
	}, ; 1052
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000003, ; uint32_t type_token_id
		i32 588; uint32_t java_name_index
	}, ; 1053
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000064, ; uint32_t type_token_id
		i32 922; uint32_t java_name_index
	}, ; 1054
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000200, ; uint32_t type_token_id
		i32 856; uint32_t java_name_index
	}, ; 1055
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200036a, ; uint32_t type_token_id
		i32 351; uint32_t java_name_index
	}, ; 1056
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000188, ; uint32_t type_token_id
		i32 795; uint32_t java_name_index
	}, ; 1057
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1255; uint32_t java_name_index
	}, ; 1058
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000030, ; uint32_t type_token_id
		i32 1101; uint32_t java_name_index
	}, ; 1059
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000d5, ; uint32_t type_token_id
		i32 8; uint32_t java_name_index
	}, ; 1060
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000060, ; uint32_t type_token_id
		i32 918; uint32_t java_name_index
	}, ; 1061
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000059, ; uint32_t type_token_id
		i32 756; uint32_t java_name_index
	}, ; 1062
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000235, ; uint32_t type_token_id
		i32 213; uint32_t java_name_index
	}, ; 1063
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000368, ; uint32_t type_token_id
		i32 350; uint32_t java_name_index
	}, ; 1064
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000104, ; uint32_t type_token_id
		i32 35; uint32_t java_name_index
	}, ; 1065
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000473, ; uint32_t type_token_id
		i32 507; uint32_t java_name_index
	}, ; 1066
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f4, ; uint32_t type_token_id
		i32 430; uint32_t java_name_index
	}, ; 1067
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000626, ; uint32_t type_token_id
		i32 1156; uint32_t java_name_index
	}, ; 1068
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x02000020, ; uint32_t type_token_id
		i32 1269; uint32_t java_name_index
	}, ; 1069
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 1299; uint32_t java_name_index
	}, ; 1070
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200011f, ; uint32_t type_token_id
		i32 50; uint32_t java_name_index
	}, ; 1071
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001de, ; uint32_t type_token_id
		i32 160; uint32_t java_name_index
	}, ; 1072
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003e2, ; uint32_t type_token_id
		i32 424; uint32_t java_name_index
	}, ; 1073
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f1, ; uint32_t type_token_id
		i32 846; uint32_t java_name_index
	}, ; 1074
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200003c, ; uint32_t type_token_id
		i32 1007; uint32_t java_name_index
	}, ; 1075
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 661; uint32_t java_name_index
	}, ; 1076
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 1045; uint32_t java_name_index
	}, ; 1077
	%struct.TypeMapJava {
		i32 4, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 591; uint32_t java_name_index
	}, ; 1078
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200037e, ; uint32_t type_token_id
		i32 366; uint32_t java_name_index
	}, ; 1079
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d9, ; uint32_t type_token_id
		i32 418; uint32_t java_name_index
	}, ; 1080
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 781; uint32_t java_name_index
	}, ; 1081
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 1304; uint32_t java_name_index
	}, ; 1082
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1301; uint32_t java_name_index
	}, ; 1083
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1296; uint32_t java_name_index
	}, ; 1084
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 960; uint32_t java_name_index
	}, ; 1085
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x02000020, ; uint32_t type_token_id
		i32 581; uint32_t java_name_index
	}, ; 1086
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001ed, ; uint32_t type_token_id
		i32 172; uint32_t java_name_index
	}, ; 1087
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200015d, ; uint32_t type_token_id
		i32 81; uint32_t java_name_index
	}, ; 1088
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000438, ; uint32_t type_token_id
		i32 475; uint32_t java_name_index
	}, ; 1089
	%struct.TypeMapJava {
		i32 41, ; uint32_t module_index
		i32 u0x0200001e, ; uint32_t type_token_id
		i32 1267; uint32_t java_name_index
	}, ; 1090
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 7; uint32_t java_name_index
	}, ; 1091
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020005fe, ; uint32_t type_token_id
		i32 1120; uint32_t java_name_index
	}, ; 1092
	%struct.TypeMapJava {
		i32 2, ; uint32_t module_index
		i32 u0x0200001d, ; uint32_t type_token_id
		i32 579; uint32_t java_name_index
	}, ; 1093
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200037c, ; uint32_t type_token_id
		i32 364; uint32_t java_name_index
	}, ; 1094
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000064, ; uint32_t type_token_id
		i32 615; uint32_t java_name_index
	}, ; 1095
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 26; uint32_t java_name_index
	}, ; 1096
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000193, ; uint32_t type_token_id
		i32 802; uint32_t java_name_index
	}, ; 1097
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000182, ; uint32_t type_token_id
		i32 106; uint32_t java_name_index
	}, ; 1098
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d0, ; uint32_t type_token_id
		i32 277; uint32_t java_name_index
	}, ; 1099
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000623, ; uint32_t type_token_id
		i32 1154; uint32_t java_name_index
	}, ; 1100
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1032; uint32_t java_name_index
	}, ; 1101
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 916; uint32_t java_name_index
	}, ; 1102
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 497; uint32_t java_name_index
	}, ; 1103
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200039c, ; uint32_t type_token_id
		i32 1171; uint32_t java_name_index
	}, ; 1104
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009f, ; uint32_t type_token_id
		i32 724; uint32_t java_name_index
	}, ; 1105
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200021b, ; uint32_t type_token_id
		i32 199; uint32_t java_name_index
	}, ; 1106
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200003e, ; uint32_t type_token_id
		i32 738; uint32_t java_name_index
	}, ; 1107
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1107; uint32_t java_name_index
	}, ; 1108
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1237; uint32_t java_name_index
	}, ; 1109
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000386, ; uint32_t type_token_id
		i32 372; uint32_t java_name_index
	}, ; 1110
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200002f, ; uint32_t type_token_id
		i32 1004; uint32_t java_name_index
	}, ; 1111
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003cf, ; uint32_t type_token_id
		i32 1199; uint32_t java_name_index
	}, ; 1112
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000383, ; uint32_t type_token_id
		i32 1150; uint32_t java_name_index
	}, ; 1113
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000198, ; uint32_t type_token_id
		i32 806; uint32_t java_name_index
	}, ; 1114
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000098, ; uint32_t type_token_id
		i32 1314; uint32_t java_name_index
	}, ; 1115
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b2, ; uint32_t type_token_id
		i32 1179; uint32_t java_name_index
	}, ; 1116
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000396, ; uint32_t type_token_id
		i32 382; uint32_t java_name_index
	}, ; 1117
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000047, ; uint32_t type_token_id
		i32 668; uint32_t java_name_index
	}, ; 1118
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003f6, ; uint32_t type_token_id
		i32 431; uint32_t java_name_index
	}, ; 1119
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000a0, ; uint32_t type_token_id
		i32 952; uint32_t java_name_index
	}, ; 1120
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200018e, ; uint32_t type_token_id
		i32 798; uint32_t java_name_index
	}, ; 1121
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003be, ; uint32_t type_token_id
		i32 1190; uint32_t java_name_index
	}, ; 1122
	%struct.TypeMapJava {
		i32 12, ; uint32_t module_index
		i32 u0x02000014, ; uint32_t type_token_id
		i32 647; uint32_t java_name_index
	}, ; 1123
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020004a2, ; uint32_t type_token_id
		i32 541; uint32_t java_name_index
	}, ; 1124
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 978; uint32_t java_name_index
	}, ; 1125
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x0200007f, ; uint32_t type_token_id
		i32 1081; uint32_t java_name_index
	}, ; 1126
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 390; uint32_t java_name_index
	}, ; 1127
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 20; uint32_t java_name_index
	}, ; 1128
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000036, ; uint32_t type_token_id
		i32 733; uint32_t java_name_index
	}, ; 1129
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000353, ; uint32_t type_token_id
		i32 1127; uint32_t java_name_index
	}, ; 1130
	%struct.TypeMapJava {
		i32 42, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 1274; uint32_t java_name_index
	}, ; 1131
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000379, ; uint32_t type_token_id
		i32 881; uint32_t java_name_index
	}, ; 1132
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1323; uint32_t java_name_index
	}, ; 1133
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200034f, ; uint32_t type_token_id
		i32 326; uint32_t java_name_index
	}, ; 1134
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002e5, ; uint32_t type_token_id
		i32 288; uint32_t java_name_index
	}, ; 1135
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1037; uint32_t java_name_index
	}, ; 1136
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000043, ; uint32_t type_token_id
		i32 740; uint32_t java_name_index
	}, ; 1137
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 238; uint32_t java_name_index
	}, ; 1138
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 489; uint32_t java_name_index
	}, ; 1139
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200049b, ; uint32_t type_token_id
		i32 535; uint32_t java_name_index
	}, ; 1140
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000114, ; uint32_t type_token_id
		i32 43; uint32_t java_name_index
	}, ; 1141
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1027; uint32_t java_name_index
	}, ; 1142
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 988; uint32_t java_name_index
	}, ; 1143
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 182; uint32_t java_name_index
	}, ; 1144
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200002a, ; uint32_t type_token_id
		i32 1097; uint32_t java_name_index
	}, ; 1145
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 1085; uint32_t java_name_index
	}, ; 1146
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002cc, ; uint32_t type_token_id
		i32 275; uint32_t java_name_index
	}, ; 1147
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000640, ; uint32_t type_token_id
		i32 1204; uint32_t java_name_index
	}, ; 1148
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000424, ; uint32_t type_token_id
		i32 461; uint32_t java_name_index
	}, ; 1149
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 778; uint32_t java_name_index
	}, ; 1150
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 86; uint32_t java_name_index
	}, ; 1151
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200003d, ; uint32_t type_token_id
		i32 1008; uint32_t java_name_index
	}, ; 1152
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000244, ; uint32_t type_token_id
		i32 870; uint32_t java_name_index
	}, ; 1153
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 38; uint32_t java_name_index
	}, ; 1154
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000415, ; uint32_t type_token_id
		i32 452; uint32_t java_name_index
	}, ; 1155
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 623; uint32_t java_name_index
	}, ; 1156
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200039d, ; uint32_t type_token_id
		i32 385; uint32_t java_name_index
	}, ; 1157
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200034b, ; uint32_t type_token_id
		i32 1121; uint32_t java_name_index
	}, ; 1158
	%struct.TypeMapJava {
		i32 6, ; uint32_t module_index
		i32 u0x02000009, ; uint32_t type_token_id
		i32 594; uint32_t java_name_index
	}, ; 1159
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000187, ; uint32_t type_token_id
		i32 110; uint32_t java_name_index
	}, ; 1160
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 498; uint32_t java_name_index
	}, ; 1161
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 491; uint32_t java_name_index
	}, ; 1162
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 938; uint32_t java_name_index
	}, ; 1163
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001d0, ; uint32_t type_token_id
		i32 152; uint32_t java_name_index
	}, ; 1164
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x02000028, ; uint32_t type_token_id
		i32 1239; uint32_t java_name_index
	}, ; 1165
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000387, ; uint32_t type_token_id
		i32 1155; uint32_t java_name_index
	}, ; 1166
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000199, ; uint32_t type_token_id
		i32 807; uint32_t java_name_index
	}, ; 1167
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200016b, ; uint32_t type_token_id
		i32 90; uint32_t java_name_index
	}, ; 1168
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 121; uint32_t java_name_index
	}, ; 1169
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000416, ; uint32_t type_token_id
		i32 453; uint32_t java_name_index
	}, ; 1170
	%struct.TypeMapJava {
		i32 29, ; uint32_t module_index
		i32 u0x02000094, ; uint32_t type_token_id
		i32 1048; uint32_t java_name_index
	}, ; 1171
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000123, ; uint32_t type_token_id
		i32 53; uint32_t java_name_index
	}, ; 1172
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 62; uint32_t java_name_index
	}, ; 1173
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1247; uint32_t java_name_index
	}, ; 1174
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 225; uint32_t java_name_index
	}, ; 1175
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200004d, ; uint32_t type_token_id
		i32 749; uint32_t java_name_index
	}, ; 1176
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200008a, ; uint32_t type_token_id
		i32 779; uint32_t java_name_index
	}, ; 1177
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 892; uint32_t java_name_index
	}, ; 1178
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c9, ; uint32_t type_token_id
		i32 410; uint32_t java_name_index
	}, ; 1179
	%struct.TypeMapJava {
		i32 5, ; uint32_t module_index
		i32 u0x0200000d, ; uint32_t type_token_id
		i32 592; uint32_t java_name_index
	}, ; 1180
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000c5, ; uint32_t type_token_id
		i32 968; uint32_t java_name_index
	}, ; 1181
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 206; uint32_t java_name_index
	}, ; 1182
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 391; uint32_t java_name_index
	}, ; 1183
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200008c, ; uint32_t type_token_id
		i32 943; uint32_t java_name_index
	}, ; 1184
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1020; uint32_t java_name_index
	}, ; 1185
	%struct.TypeMapJava {
		i32 27, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1023; uint32_t java_name_index
	}, ; 1186
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000088, ; uint32_t type_token_id
		i32 707; uint32_t java_name_index
	}, ; 1187
	%struct.TypeMapJava {
		i32 13, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 651; uint32_t java_name_index
	}, ; 1188
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200009e, ; uint32_t type_token_id
		i32 951; uint32_t java_name_index
	}, ; 1189
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 217; uint32_t java_name_index
	}, ; 1190
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000092, ; uint32_t type_token_id
		i32 1308; uint32_t java_name_index
	}, ; 1191
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200015a, ; uint32_t type_token_id
		i32 78; uint32_t java_name_index
	}, ; 1192
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003ba, ; uint32_t type_token_id
		i32 401; uint32_t java_name_index
	}, ; 1193
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 947; uint32_t java_name_index
	}, ; 1194
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200033a, ; uint32_t type_token_id
		i32 1117; uint32_t java_name_index
	}, ; 1195
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000b3, ; uint32_t type_token_id
		i32 961; uint32_t java_name_index
	}, ; 1196
	%struct.TypeMapJava {
		i32 7, ; uint32_t module_index
		i32 u0x0200000b, ; uint32_t type_token_id
		i32 602; uint32_t java_name_index
	}, ; 1197
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1230; uint32_t java_name_index
	}, ; 1198
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 223; uint32_t java_name_index
	}, ; 1199
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000093, ; uint32_t type_token_id
		i32 1309; uint32_t java_name_index
	}, ; 1200
	%struct.TypeMapJava {
		i32 11, ; uint32_t module_index
		i32 u0x02000058, ; uint32_t type_token_id
		i32 641; uint32_t java_name_index
	}, ; 1201
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200005a, ; uint32_t type_token_id
		i32 607; uint32_t java_name_index
	}, ; 1202
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000478, ; uint32_t type_token_id
		i32 512; uint32_t java_name_index
	}, ; 1203
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000fa, ; uint32_t type_token_id
		i32 995; uint32_t java_name_index
	}, ; 1204
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000075, ; uint32_t type_token_id
		i32 1285; uint32_t java_name_index
	}, ; 1205
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x02000006, ; uint32_t type_token_id
		i32 1016; uint32_t java_name_index
	}, ; 1206
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000070, ; uint32_t type_token_id
		i32 765; uint32_t java_name_index
	}, ; 1207
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000161, ; uint32_t type_token_id
		i32 84; uint32_t java_name_index
	}, ; 1208
	%struct.TypeMapJava {
		i32 28, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1033; uint32_t java_name_index
	}, ; 1209
	%struct.TypeMapJava {
		i32 3, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 585; uint32_t java_name_index
	}, ; 1210
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x02000023, ; uint32_t type_token_id
		i32 1091; uint32_t java_name_index
	}, ; 1211
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000095, ; uint32_t type_token_id
		i32 1311; uint32_t java_name_index
	}, ; 1212
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 398; uint32_t java_name_index
	}, ; 1213
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000426, ; uint32_t type_token_id
		i32 462; uint32_t java_name_index
	}, ; 1214
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x0200009b, ; uint32_t type_token_id
		i32 1317; uint32_t java_name_index
	}, ; 1215
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 17; uint32_t java_name_index
	}, ; 1216
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 481; uint32_t java_name_index
	}, ; 1217
	%struct.TypeMapJava {
		i32 21, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 890; uint32_t java_name_index
	}, ; 1218
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 910; uint32_t java_name_index
	}, ; 1219
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003df, ; uint32_t type_token_id
		i32 1215; uint32_t java_name_index
	}, ; 1220
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000f7, ; uint32_t type_token_id
		i32 28; uint32_t java_name_index
	}, ; 1221
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b6, ; uint32_t type_token_id
		i32 1182; uint32_t java_name_index
	}, ; 1222
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200042a, ; uint32_t type_token_id
		i32 465; uint32_t java_name_index
	}, ; 1223
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000066, ; uint32_t type_token_id
		i32 617; uint32_t java_name_index
	}, ; 1224
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200022b, ; uint32_t type_token_id
		i32 208; uint32_t java_name_index
	}, ; 1225
	%struct.TypeMapJava {
		i32 1, ; uint32_t module_index
		i32 u0x02000008, ; uint32_t type_token_id
		i32 566; uint32_t java_name_index
	}, ; 1226
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000436, ; uint32_t type_token_id
		i32 473; uint32_t java_name_index
	}, ; 1227
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a1, ; uint32_t type_token_id
		i32 1322; uint32_t java_name_index
	}, ; 1228
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000171, ; uint32_t type_token_id
		i32 94; uint32_t java_name_index
	}, ; 1229
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 796; uint32_t java_name_index
	}, ; 1230
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000074, ; uint32_t type_token_id
		i32 1076; uint32_t java_name_index
	}, ; 1231
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 467; uint32_t java_name_index
	}, ; 1232
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x0200003a, ; uint32_t type_token_id
		i32 736; uint32_t java_name_index
	}, ; 1233
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000ef, ; uint32_t type_token_id
		i32 991; uint32_t java_name_index
	}, ; 1234
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003b9, ; uint32_t type_token_id
		i32 1185; uint32_t java_name_index
	}, ; 1235
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000497, ; uint32_t type_token_id
		i32 532; uint32_t java_name_index
	}, ; 1236
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x02000007, ; uint32_t type_token_id
		i32 1017; uint32_t java_name_index
	}, ; 1237
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000363, ; uint32_t type_token_id
		i32 345; uint32_t java_name_index
	}, ; 1238
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 543; uint32_t java_name_index
	}, ; 1239
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 5; uint32_t java_name_index
	}, ; 1240
	%struct.TypeMapJava {
		i32 40, ; uint32_t module_index
		i32 u0x02000005, ; uint32_t type_token_id
		i32 1258; uint32_t java_name_index
	}, ; 1241
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000366, ; uint32_t type_token_id
		i32 348; uint32_t java_name_index
	}, ; 1242
	%struct.TypeMapJava {
		i32 22, ; uint32_t module_index
		i32 u0x02000028, ; uint32_t type_token_id
		i32 896; uint32_t java_name_index
	}, ; 1243
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1170; uint32_t java_name_index
	}, ; 1244
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 117; uint32_t java_name_index
	}, ; 1245
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 209; uint32_t java_name_index
	}, ; 1246
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003bd, ; uint32_t type_token_id
		i32 1189; uint32_t java_name_index
	}, ; 1247
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000085, ; uint32_t type_token_id
		i32 704; uint32_t java_name_index
	}, ; 1248
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000061, ; uint32_t type_token_id
		i32 1065; uint32_t java_name_index
	}, ; 1249
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1244; uint32_t java_name_index
	}, ; 1250
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 298; uint32_t java_name_index
	}, ; 1251
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 927; uint32_t java_name_index
	}, ; 1252
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200040a, ; uint32_t type_token_id
		i32 445; uint32_t java_name_index
	}, ; 1253
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200018c, ; uint32_t type_token_id
		i32 113; uint32_t java_name_index
	}, ; 1254
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000045, ; uint32_t type_token_id
		i32 742; uint32_t java_name_index
	}, ; 1255
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002bd, ; uint32_t type_token_id
		i32 268; uint32_t java_name_index
	}, ; 1256
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002ed, ; uint32_t type_token_id
		i32 292; uint32_t java_name_index
	}, ; 1257
	%struct.TypeMapJava {
		i32 32, ; uint32_t module_index
		i32 u0x0200004e, ; uint32_t type_token_id
		i32 1108; uint32_t java_name_index
	}, ; 1258
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200018e, ; uint32_t type_token_id
		i32 114; uint32_t java_name_index
	}, ; 1259
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000dd, ; uint32_t type_token_id
		i32 980; uint32_t java_name_index
	}, ; 1260
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003c7, ; uint32_t type_token_id
		i32 409; uint32_t java_name_index
	}, ; 1261
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200007d, ; uint32_t type_token_id
		i32 698; uint32_t java_name_index
	}, ; 1262
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200008b, ; uint32_t type_token_id
		i32 710; uint32_t java_name_index
	}, ; 1263
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000038, ; uint32_t type_token_id
		i32 735; uint32_t java_name_index
	}, ; 1264
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000e9, ; uint32_t type_token_id
		i32 791; uint32_t java_name_index
	}, ; 1265
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000095, ; uint32_t type_token_id
		i32 948; uint32_t java_name_index
	}, ; 1266
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200037f, ; uint32_t type_token_id
		i32 367; uint32_t java_name_index
	}, ; 1267
	%struct.TypeMapJava {
		i32 39, ; uint32_t module_index
		i32 u0x02000012, ; uint32_t type_token_id
		i32 1254; uint32_t java_name_index
	}, ; 1268
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1180; uint32_t java_name_index
	}, ; 1269
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f4, ; uint32_t type_token_id
		i32 848; uint32_t java_name_index
	}, ; 1270
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 496; uint32_t java_name_index
	}, ; 1271
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x02000076, ; uint32_t type_token_id
		i32 769; uint32_t java_name_index
	}, ; 1272
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x020000a3, ; uint32_t type_token_id
		i32 728; uint32_t java_name_index
	}, ; 1273
	%struct.TypeMapJava {
		i32 25, ; uint32_t module_index
		i32 u0x0200002d, ; uint32_t type_token_id
		i32 1003; uint32_t java_name_index
	}, ; 1274
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 969; uint32_t java_name_index
	}, ; 1275
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001cd, ; uint32_t type_token_id
		i32 149; uint32_t java_name_index
	}, ; 1276
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000417, ; uint32_t type_token_id
		i32 454; uint32_t java_name_index
	}, ; 1277
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x020000eb, ; uint32_t type_token_id
		i32 989; uint32_t java_name_index
	}, ; 1278
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x02000061, ; uint32_t type_token_id
		i32 612; uint32_t java_name_index
	}, ; 1279
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200039f, ; uint32_t type_token_id
		i32 1173; uint32_t java_name_index
	}, ; 1280
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200005e, ; uint32_t type_token_id
		i32 684; uint32_t java_name_index
	}, ; 1281
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x0200006a, ; uint32_t type_token_id
		i32 620; uint32_t java_name_index
	}, ; 1282
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x0200009c, ; uint32_t type_token_id
		i32 721; uint32_t java_name_index
	}, ; 1283
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200043d, ; uint32_t type_token_id
		i32 478; uint32_t java_name_index
	}, ; 1284
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000099, ; uint32_t type_token_id
		i32 1089; uint32_t java_name_index
	}, ; 1285
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200047a, ; uint32_t type_token_id
		i32 514; uint32_t java_name_index
	}, ; 1286
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 696; uint32_t java_name_index
	}, ; 1287
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200017d, ; uint32_t type_token_id
		i32 103; uint32_t java_name_index
	}, ; 1288
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020000f8, ; uint32_t type_token_id
		i32 794; uint32_t java_name_index
	}, ; 1289
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d5, ; uint32_t type_token_id
		i32 281; uint32_t java_name_index
	}, ; 1290
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000346, ; uint32_t type_token_id
		i32 318; uint32_t java_name_index
	}, ; 1291
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x02000074, ; uint32_t type_token_id
		i32 1284; uint32_t java_name_index
	}, ; 1292
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 235; uint32_t java_name_index
	}, ; 1293
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 693; uint32_t java_name_index
	}, ; 1294
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000db, ; uint32_t type_token_id
		i32 12; uint32_t java_name_index
	}, ; 1295
	%struct.TypeMapJava {
		i32 26, ; uint32_t module_index
		i32 u0x02000005, ; uint32_t type_token_id
		i32 1015; uint32_t java_name_index
	}, ; 1296
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x0200031e, ; uint32_t type_token_id
		i32 304; uint32_t java_name_index
	}, ; 1297
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000aa, ; uint32_t type_token_id
		i32 1329; uint32_t java_name_index
	}, ; 1298
	%struct.TypeMapJava {
		i32 38, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1246; uint32_t java_name_index
	}, ; 1299
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000352, ; uint32_t type_token_id
		i32 1126; uint32_t java_name_index
	}, ; 1300
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000197, ; uint32_t type_token_id
		i32 805; uint32_t java_name_index
	}, ; 1301
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x02000203, ; uint32_t type_token_id
		i32 858; uint32_t java_name_index
	}, ; 1302
	%struct.TypeMapJava {
		i32 19, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 747; uint32_t java_name_index
	}, ; 1303
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200008f, ; uint32_t type_token_id
		i32 945; uint32_t java_name_index
	}, ; 1304
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001e3, ; uint32_t type_token_id
		i32 163; uint32_t java_name_index
	}, ; 1305
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200005b, ; uint32_t type_token_id
		i32 914; uint32_t java_name_index
	}, ; 1306
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x020000a6, ; uint32_t type_token_id
		i32 1326; uint32_t java_name_index
	}, ; 1307
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 533; uint32_t java_name_index
	}, ; 1308
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 177; uint32_t java_name_index
	}, ; 1309
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x0200062b, ; uint32_t type_token_id
		i32 1161; uint32_t java_name_index
	}, ; 1310
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x020003da, ; uint32_t type_token_id
		i32 1208; uint32_t java_name_index
	}, ; 1311
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000053, ; uint32_t type_token_id
		i32 678; uint32_t java_name_index
	}, ; 1312
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 60; uint32_t java_name_index
	}, ; 1313
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020002d2, ; uint32_t type_token_id
		i32 279; uint32_t java_name_index
	}, ; 1314
	%struct.TypeMapJava {
		i32 24, ; uint32_t module_index
		i32 u0x0200005c, ; uint32_t type_token_id
		i32 997; uint32_t java_name_index
	}, ; 1315
	%struct.TypeMapJava {
		i32 35, ; uint32_t module_index
		i32 u0x02000385, ; uint32_t type_token_id
		i32 1152; uint32_t java_name_index
	}, ; 1316
	%struct.TypeMapJava {
		i32 31, ; uint32_t module_index
		i32 u0x02000083, ; uint32_t type_token_id
		i32 1083; uint32_t java_name_index
	}, ; 1317
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x02000172, ; uint32_t type_token_id
		i32 95; uint32_t java_name_index
	}, ; 1318
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 930; uint32_t java_name_index
	}, ; 1319
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x0200037a, ; uint32_t type_token_id
		i32 882; uint32_t java_name_index
	}, ; 1320
	%struct.TypeMapJava {
		i32 9, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 608; uint32_t java_name_index
	}, ; 1321
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020001c1, ; uint32_t type_token_id
		i32 141; uint32_t java_name_index
	}, ; 1322
	%struct.TypeMapJava {
		i32 20, ; uint32_t module_index
		i32 u0x020001f3, ; uint32_t type_token_id
		i32 847; uint32_t java_name_index
	}, ; 1323
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020003d0, ; uint32_t type_token_id
		i32 413; uint32_t java_name_index
	}, ; 1324
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 450; uint32_t java_name_index
	}, ; 1325
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 69; uint32_t java_name_index
	}, ; 1326
	%struct.TypeMapJava {
		i32 17, ; uint32_t module_index
		i32 u0x02000048, ; uint32_t type_token_id
		i32 669; uint32_t java_name_index
	}, ; 1327
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x02000069, ; uint32_t type_token_id
		i32 926; uint32_t java_name_index
	}, ; 1328
	%struct.TypeMapJava {
		i32 43, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 1279; uint32_t java_name_index
	}, ; 1329
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x020000fb, ; uint32_t type_token_id
		i32 30; uint32_t java_name_index
	}, ; 1330
	%struct.TypeMapJava {
		i32 23, ; uint32_t module_index
		i32 u0x0200008e, ; uint32_t type_token_id
		i32 944; uint32_t java_name_index
	}, ; 1331
	%struct.TypeMapJava {
		i32 8, ; uint32_t module_index
		i32 u0x00000000, ; uint32_t type_token_id
		i32 76; uint32_t java_name_index
	} ; 1332
], align 16

; Java type names
@java_type_names = dso_local local_unnamed_addr constant [1333 x ptr] [
	ptr @.tmr.0, ; 0 ('org/xmlpull/v1/XmlPullParser')
	ptr @.tmr.1, ; 1 ('org/xmlpull/v1/XmlPullParserException')
	ptr @.tmr.2, ; 2 ('org/xml/sax/Attributes')
	ptr @.tmr.3, ; 3 ('org/xml/sax/ContentHandler')
	ptr @.tmr.4, ; 4 ('org/xml/sax/DTDHandler')
	ptr @.tmr.5, ; 5 ('org/xml/sax/EntityResolver')
	ptr @.tmr.6, ; 6 ('org/xml/sax/ErrorHandler')
	ptr @.tmr.7, ; 7 ('org/xml/sax/Locator')
	ptr @.tmr.8, ; 8 ('org/xml/sax/InputSource')
	ptr @.tmr.9, ; 9 ('org/xml/sax/XMLReader')
	ptr @.tmr.10, ; 10 ('org/xml/sax/SAXException')
	ptr @.tmr.11, ; 11 ('org/xml/sax/SAXParseException')
	ptr @.tmr.12, ; 12 ('javax/security/cert/Certificate')
	ptr @.tmr.13, ; 13 ('javax/security/cert/X509Certificate')
	ptr @.tmr.14, ; 14 ('javax/security/auth/Subject')
	ptr @.tmr.15, ; 15 ('javax/net/SocketFactory')
	ptr @.tmr.16, ; 16 ('javax/net/ssl/HttpsURLConnection')
	ptr @.tmr.17, ; 17 ('javax/net/ssl/HostnameVerifier')
	ptr @.tmr.18, ; 18 ('javax/net/ssl/KeyManager')
	ptr @.tmr.19, ; 19 ('javax/net/ssl/SSLSession')
	ptr @.tmr.20, ; 20 ('javax/net/ssl/SSLSessionContext')
	ptr @.tmr.21, ; 21 ('javax/net/ssl/TrustManager')
	ptr @.tmr.22, ; 22 ('javax/net/ssl/KeyManagerFactory')
	ptr @.tmr.23, ; 23 ('javax/net/ssl/SSLContext')
	ptr @.tmr.24, ; 24 ('javax/net/ssl/SSLSocketFactory')
	ptr @.tmr.25, ; 25 ('javax/net/ssl/TrustManagerFactory')
	ptr @.tmr.26, ; 26 ('javax/microedition/khronos/opengles/GL')
	ptr @.tmr.27, ; 27 ('javax/microedition/khronos/opengles/GL10')
	ptr @.tmr.28, ; 28 ('javax/microedition/khronos/egl/EGLContext')
	ptr @.tmr.29, ; 29 ('javax/microedition/khronos/egl/EGLConfig')
	ptr @.tmr.30, ; 30 ('javax/microedition/khronos/egl/EGLDisplay')
	ptr @.tmr.31, ; 31 ('javax/microedition/khronos/egl/EGLSurface')
	ptr @.tmr.32, ; 32 ('javax/microedition/khronos/egl/EGL')
	ptr @.tmr.33, ; 33 ('mono/internal/javax/microedition/khronos/egl/EGL10')
	ptr @.tmr.34, ; 34 ('javax/microedition/khronos/egl/EGL10')
	ptr @.tmr.35, ; 35 ('android/window/BackEvent')
	ptr @.tmr.36, ; 36 ('android/window/InputTransferToken')
	ptr @.tmr.37, ; 37 ('android/window/OnBackInvokedCallback')
	ptr @.tmr.38, ; 38 ('android/window/OnBackInvokedDispatcher')
	ptr @.tmr.39, ; 39 ('android/window/TrustedPresentationThresholds')
	ptr @.tmr.40, ; 40 ('android/webkit/CookieManager')
	ptr @.tmr.41, ; 41 ('android/webkit/ValueCallback')
	ptr @.tmr.42, ; 42 ('android/webkit/WebResourceRequest')
	ptr @.tmr.43, ; 43 ('android/webkit/RenderProcessGoneDetail')
	ptr @.tmr.44, ; 44 ('android/webkit/WebChromeClient')
	ptr @.tmr.45, ; 45 ('android/webkit/WebChromeClient$CustomViewCallback')
	ptr @.tmr.46, ; 46 ('android/webkit/WebChromeClient$FileChooserParams')
	ptr @.tmr.47, ; 47 ('android/webkit/WebMessage')
	ptr @.tmr.48, ; 48 ('android/webkit/WebResourceError')
	ptr @.tmr.49, ; 49 ('android/webkit/WebResourceResponse')
	ptr @.tmr.50, ; 50 ('android/webkit/WebSettings')
	ptr @.tmr.51, ; 51 ('android/webkit/WebView')
	ptr @.tmr.52, ; 52 ('android/webkit/WebViewClient')
	ptr @.tmr.53, ; 53 ('android/database/CharArrayBuffer')
	ptr @.tmr.54, ; 54 ('android/database/ContentObserver')
	ptr @.tmr.55, ; 55 ('android/database/DataSetObserver')
	ptr @.tmr.56, ; 56 ('android/database/Cursor')
	ptr @.tmr.57, ; 57 ('android/widget/AbsListView')
	ptr @.tmr.58, ; 58 ('android/widget/AbsListView$OnScrollListener')
	ptr @.tmr.59, ; 59 ('android/widget/AdapterView')
	ptr @.tmr.60, ; 60 ('android/widget/AdapterView$OnItemClickListener')
	ptr @.tmr.61, ; 61 ('mono/android/widget/AdapterView_OnItemClickListenerImplementor')
	ptr @.tmr.62, ; 62 ('android/widget/AdapterView$OnItemLongClickListener')
	ptr @.tmr.63, ; 63 ('android/widget/AdapterView$OnItemSelectedListener')
	ptr @.tmr.64, ; 64 ('android/widget/AutoCompleteTextView')
	ptr @.tmr.65, ; 65 ('android/widget/BaseAdapter')
	ptr @.tmr.66, ; 66 ('android/widget/DatePicker')
	ptr @.tmr.67, ; 67 ('android/widget/TextView')
	ptr @.tmr.68, ; 68 ('android/widget/TextView$BufferType')
	ptr @.tmr.69, ; 69 ('android/widget/TextView$OnEditorActionListener')
	ptr @.tmr.70, ; 70 ('mono/android/widget/TextView_OnEditorActionListenerImplementor')
	ptr @.tmr.71, ; 71 ('android/widget/AbsoluteLayout')
	ptr @.tmr.72, ; 72 ('android/widget/AbsSeekBar')
	ptr @.tmr.73, ; 73 ('android/widget/Button')
	ptr @.tmr.74, ; 74 ('android/widget/CheckBox')
	ptr @.tmr.75, ; 75 ('android/widget/CompoundButton')
	ptr @.tmr.76, ; 76 ('android/widget/CompoundButton$OnCheckedChangeListener')
	ptr @.tmr.77, ; 77 ('mono/android/widget/CompoundButton_OnCheckedChangeListenerImplementor')
	ptr @.tmr.78, ; 78 ('android/widget/EdgeEffect')
	ptr @.tmr.79, ; 79 ('android/widget/EditText')
	ptr @.tmr.80, ; 80 ('android/widget/Filter')
	ptr @.tmr.81, ; 81 ('android/widget/Filter$FilterResults')
	ptr @.tmr.82, ; 82 ('android/widget/FrameLayout')
	ptr @.tmr.83, ; 83 ('android/widget/FrameLayout$LayoutParams')
	ptr @.tmr.84, ; 84 ('android/widget/HorizontalScrollView')
	ptr @.tmr.85, ; 85 ('android/widget/Adapter')
	ptr @.tmr.86, ; 86 ('android/widget/Filterable')
	ptr @.tmr.87, ; 87 ('android/widget/FilterQueryProvider')
	ptr @.tmr.88, ; 88 ('android/widget/ListAdapter')
	ptr @.tmr.89, ; 89 ('android/widget/ImageButton')
	ptr @.tmr.90, ; 90 ('android/widget/ImageView')
	ptr @.tmr.91, ; 91 ('android/widget/ImageView$ScaleType')
	ptr @.tmr.92, ; 92 ('android/widget/SectionIndexer')
	ptr @.tmr.93, ; 93 ('android/widget/SpinnerAdapter')
	ptr @.tmr.94, ; 94 ('android/widget/LinearLayout')
	ptr @.tmr.95, ; 95 ('android/widget/LinearLayout$LayoutParams')
	ptr @.tmr.96, ; 96 ('android/widget/ListView')
	ptr @.tmr.97, ; 97 ('android/widget/ProgressBar')
	ptr @.tmr.98, ; 98 ('android/widget/RadioButton')
	ptr @.tmr.99, ; 99 ('android/widget/RemoteViews')
	ptr @.tmr.100, ; 100 ('android/widget/SearchView')
	ptr @.tmr.101, ; 101 ('android/widget/SeekBar')
	ptr @.tmr.102, ; 102 ('android/widget/SeekBar$OnSeekBarChangeListener')
	ptr @.tmr.103, ; 103 ('android/widget/Switch')
	ptr @.tmr.104, ; 104 ('android/widget/TimePicker')
	ptr @.tmr.105, ; 105 ('android/util/Log')
	ptr @.tmr.106, ; 106 ('android/util/DisplayMetrics')
	ptr @.tmr.107, ; 107 ('android/util/AttributeSet')
	ptr @.tmr.108, ; 108 ('android/util/Pair')
	ptr @.tmr.109, ; 109 ('android/util/SizeF')
	ptr @.tmr.110, ; 110 ('android/util/SparseArray')
	ptr @.tmr.111, ; 111 ('android/util/StateSet')
	ptr @.tmr.112, ; 112 ('android/util/TypedValue')
	ptr @.tmr.113, ; 113 ('mono/android/text/TextWatcherImplementor')
	ptr @.tmr.114, ; 114 ('android/text/Html')
	ptr @.tmr.115, ; 115 ('android/text/Html$ImageGetter')
	ptr @.tmr.116, ; 116 ('android/text/Html$TagHandler')
	ptr @.tmr.117, ; 117 ('android/text/Editable')
	ptr @.tmr.118, ; 118 ('android/text/GetChars')
	ptr @.tmr.119, ; 119 ('android/text/InputFilter$LengthFilter')
	ptr @.tmr.120, ; 120 ('android/text/InputFilter')
	ptr @.tmr.121, ; 121 ('android/text/NoCopySpan')
	ptr @.tmr.122, ; 122 ('android/text/Spannable')
	ptr @.tmr.123, ; 123 ('android/text/Spanned')
	ptr @.tmr.124, ; 124 ('android/text/TextDirectionHeuristic')
	ptr @.tmr.125, ; 125 ('android/text/TextWatcher')
	ptr @.tmr.126, ; 126 ('android/text/Layout')
	ptr @.tmr.127, ; 127 ('android/text/Layout$Alignment')
	ptr @.tmr.128, ; 128 ('android/text/SpannableString')
	ptr @.tmr.129, ; 129 ('android/text/SpannableStringBuilder')
	ptr @.tmr.130, ; 130 ('android/text/SpannableStringInternal')
	ptr @.tmr.131, ; 131 ('android/text/StaticLayout')
	ptr @.tmr.132, ; 132 ('android/text/StaticLayout$Builder')
	ptr @.tmr.133, ; 133 ('android/text/TextDirectionHeuristics')
	ptr @.tmr.134, ; 134 ('android/text/TextPaint')
	ptr @.tmr.135, ; 135 ('android/text/TextUtils')
	ptr @.tmr.136, ; 136 ('android/text/TextUtils$TruncateAt')
	ptr @.tmr.137, ; 137 ('android/text/style/BackgroundColorSpan')
	ptr @.tmr.138, ; 138 ('android/text/style/BulletSpan')
	ptr @.tmr.139, ; 139 ('android/text/style/CharacterStyle')
	ptr @.tmr.140, ; 140 ('android/text/style/ClickableSpan')
	ptr @.tmr.141, ; 141 ('android/text/style/ForegroundColorSpan')
	ptr @.tmr.142, ; 142 ('android/text/style/LineHeightSpan')
	ptr @.tmr.143, ; 143 ('android/text/style/ParagraphStyle')
	ptr @.tmr.144, ; 144 ('android/text/style/WrapTogetherSpan')
	ptr @.tmr.145, ; 145 ('android/text/style/MetricAffectingSpan')
	ptr @.tmr.146, ; 146 ('android/text/style/StrikethroughSpan')
	ptr @.tmr.147, ; 147 ('android/text/style/StyleSpan')
	ptr @.tmr.148, ; 148 ('android/text/style/SubscriptSpan')
	ptr @.tmr.149, ; 149 ('android/text/style/SuperscriptSpan')
	ptr @.tmr.150, ; 150 ('android/text/style/TypefaceSpan')
	ptr @.tmr.151, ; 151 ('android/text/style/UnderlineSpan')
	ptr @.tmr.152, ; 152 ('android/text/method/BaseKeyListener')
	ptr @.tmr.153, ; 153 ('android/text/method/DigitsKeyListener')
	ptr @.tmr.154, ; 154 ('android/text/method/KeyListener')
	ptr @.tmr.155, ; 155 ('android/text/method/MovementMethod')
	ptr @.tmr.156, ; 156 ('android/text/method/TransformationMethod')
	ptr @.tmr.157, ; 157 ('android/text/method/MetaKeyKeyListener')
	ptr @.tmr.158, ; 158 ('android/text/method/NumberKeyListener')
	ptr @.tmr.159, ; 159 ('android/text/format/DateFormat')
	ptr @.tmr.160, ; 160 ('android/preference/PreferenceManager')
	ptr @.tmr.161, ; 161 ('android/opengl/GLSurfaceView')
	ptr @.tmr.162, ; 162 ('android/opengl/GLSurfaceView$Renderer')
	ptr @.tmr.163, ; 163 ('android/opengl/GLDebugHelper')
	ptr @.tmr.164, ; 164 ('android/opengl/GLES10')
	ptr @.tmr.165, ; 165 ('android/opengl/GLES20')
	ptr @.tmr.166, ; 166 ('android/opengl/Matrix')
	ptr @.tmr.167, ; 167 ('android/os/Handler')
	ptr @.tmr.168, ; 168 ('android/os/Message')
	ptr @.tmr.169, ; 169 ('android/os/PowerManager')
	ptr @.tmr.170, ; 170 ('android/os/BaseBundle')
	ptr @.tmr.171, ; 171 ('android/os/Binder')
	ptr @.tmr.172, ; 172 ('android/os/Build')
	ptr @.tmr.173, ; 173 ('android/os/Build$VERSION')
	ptr @.tmr.174, ; 174 ('android/os/Bundle')
	ptr @.tmr.175, ; 175 ('android/os/CancellationSignal')
	ptr @.tmr.176, ; 176 ('android/os/Environment')
	ptr @.tmr.177, ; 177 ('android/os/IBinder$DeathRecipient')
	ptr @.tmr.178, ; 178 ('android/os/IBinder')
	ptr @.tmr.179, ; 179 ('android/os/IBinder$FrozenStateChangeCallback')
	ptr @.tmr.180, ; 180 ('android/os/IInterface')
	ptr @.tmr.181, ; 181 ('android/os/Parcelable$Creator')
	ptr @.tmr.182, ; 182 ('android/os/Parcelable')
	ptr @.tmr.183, ; 183 ('android/os/LocaleList')
	ptr @.tmr.184, ; 184 ('android/os/Looper')
	ptr @.tmr.185, ; 185 ('android/os/Parcel')
	ptr @.tmr.186, ; 186 ('android/os/PersistableBundle')
	ptr @.tmr.187, ; 187 ('android/media/ExifInterface')
	ptr @.tmr.188, ; 188 ('android/animation/Animator')
	ptr @.tmr.189, ; 189 ('android/animation/Animator$AnimatorListener')
	ptr @.tmr.190, ; 190 ('mono/android/animation/AnimatorEventDispatcher')
	ptr @.tmr.191, ; 191 ('android/animation/ValueAnimator')
	ptr @.tmr.192, ; 192 ('android/animation/ValueAnimator$AnimatorUpdateListener')
	ptr @.tmr.193, ; 193 ('mono/android/animation/ValueAnimator_AnimatorUpdateListenerImplementor')
	ptr @.tmr.194, ; 194 ('android/animation/ValueAnimator$DurationScaleChangeListener')
	ptr @.tmr.195, ; 195 ('android/animation/AnimatorListenerAdapter')
	ptr @.tmr.196, ; 196 ('android/animation/TimeInterpolator')
	ptr @.tmr.197, ; 197 ('android/view/WindowManager$LayoutParams')
	ptr @.tmr.198, ; 198 ('android/view/View')
	ptr @.tmr.199, ; 199 ('android/view/View$AccessibilityDelegate')
	ptr @.tmr.200, ; 200 ('android/view/View$DragShadowBuilder')
	ptr @.tmr.201, ; 201 ('android/view/View$MeasureSpec')
	ptr @.tmr.202, ; 202 ('android/view/View$OnAttachStateChangeListener')
	ptr @.tmr.203, ; 203 ('mono/android/view/View_OnAttachStateChangeListenerImplementor')
	ptr @.tmr.204, ; 204 ('android/view/View$OnClickListener')
	ptr @.tmr.205, ; 205 ('mono/android/view/View_OnClickListenerImplementor')
	ptr @.tmr.206, ; 206 ('android/view/View$OnDragListener')
	ptr @.tmr.207, ; 207 ('android/view/View$OnFocusChangeListener')
	ptr @.tmr.208, ; 208 ('mono/android/view/View_OnFocusChangeListenerImplementor')
	ptr @.tmr.209, ; 209 ('android/view/View$OnHoverListener')
	ptr @.tmr.210, ; 210 ('android/view/View$OnKeyListener')
	ptr @.tmr.211, ; 211 ('mono/android/view/View_OnKeyListenerImplementor')
	ptr @.tmr.212, ; 212 ('android/view/View$OnLayoutChangeListener')
	ptr @.tmr.213, ; 213 ('mono/android/view/View_OnLayoutChangeListenerImplementor')
	ptr @.tmr.214, ; 214 ('android/view/View$OnLongClickListener')
	ptr @.tmr.215, ; 215 ('android/view/View$OnScrollChangeListener')
	ptr @.tmr.216, ; 216 ('mono/android/view/View_OnScrollChangeListenerImplementor')
	ptr @.tmr.217, ; 217 ('android/view/View$OnTouchListener')
	ptr @.tmr.218, ; 218 ('mono/android/view/View_OnTouchListenerImplementor')
	ptr @.tmr.219, ; 219 ('android/view/KeyEvent')
	ptr @.tmr.220, ; 220 ('android/view/LayoutInflater')
	ptr @.tmr.221, ; 221 ('android/view/MotionEvent')
	ptr @.tmr.222, ; 222 ('android/view/ViewTreeObserver')
	ptr @.tmr.223, ; 223 ('android/view/ViewTreeObserver$OnGlobalLayoutListener')
	ptr @.tmr.224, ; 224 ('android/view/Window')
	ptr @.tmr.225, ; 225 ('android/view/Window$Callback')
	ptr @.tmr.226, ; 226 ('android/view/ActionMode')
	ptr @.tmr.227, ; 227 ('android/view/ActionMode$Callback')
	ptr @.tmr.228, ; 228 ('android/view/ActionProvider')
	ptr @.tmr.229, ; 229 ('android/view/Choreographer')
	ptr @.tmr.230, ; 230 ('android/view/ContentInfo')
	ptr @.tmr.231, ; 231 ('android/view/ContextThemeWrapper')
	ptr @.tmr.232, ; 232 ('android/view/Display')
	ptr @.tmr.233, ; 233 ('android/view/DragEvent')
	ptr @.tmr.234, ; 234 ('android/view/GestureDetector')
	ptr @.tmr.235, ; 235 ('android/view/GestureDetector$OnDoubleTapListener')
	ptr @.tmr.236, ; 236 ('android/view/GestureDetector$OnGestureListener')
	ptr @.tmr.237, ; 237 ('android/view/ContextMenu$ContextMenuInfo')
	ptr @.tmr.238, ; 238 ('android/view/ContextMenu')
	ptr @.tmr.239, ; 239 ('android/view/Menu')
	ptr @.tmr.240, ; 240 ('android/view/MenuItem$OnActionExpandListener')
	ptr @.tmr.241, ; 241 ('android/view/MenuItem$OnMenuItemClickListener')
	ptr @.tmr.242, ; 242 ('android/view/MenuItem')
	ptr @.tmr.243, ; 243 ('android/view/InputEvent')
	ptr @.tmr.244, ; 244 ('android/view/SubMenu')
	ptr @.tmr.245, ; 245 ('android/view/SurfaceControlInputReceiver')
	ptr @.tmr.246, ; 246 ('android/view/SurfaceHolder$Callback')
	ptr @.tmr.247, ; 247 ('android/view/SurfaceHolder')
	ptr @.tmr.248, ; 248 ('android/view/ViewManager')
	ptr @.tmr.249, ; 249 ('android/view/ViewParent')
	ptr @.tmr.250, ; 250 ('android/view/WindowInsetsAnimationController')
	ptr @.tmr.251, ; 251 ('android/view/WindowInsetsAnimationControlListener')
	ptr @.tmr.252, ; 252 ('android/view/WindowInsetsController')
	ptr @.tmr.253, ; 253 ('android/view/WindowInsetsController$OnControllableInsetsChangedListener')
	ptr @.tmr.254, ; 254 ('android/view/WindowManager')
	ptr @.tmr.255, ; 255 ('android/view/KeyboardShortcutGroup')
	ptr @.tmr.256, ; 256 ('android/view/KeyboardShortcutInfo')
	ptr @.tmr.257, ; 257 ('android/view/MenuInflater')
	ptr @.tmr.258, ; 258 ('android/view/OrientationEventListener')
	ptr @.tmr.259, ; 259 ('android/view/ScaleGestureDetector')
	ptr @.tmr.260, ; 260 ('android/view/ScaleGestureDetector$OnScaleGestureListener')
	ptr @.tmr.261, ; 261 ('android/view/ScaleGestureDetector$SimpleOnScaleGestureListener')
	ptr @.tmr.262, ; 262 ('android/view/SearchEvent')
	ptr @.tmr.263, ; 263 ('android/view/Surface')
	ptr @.tmr.264, ; 264 ('android/view/SurfaceControl')
	ptr @.tmr.265, ; 265 ('android/view/SurfaceView')
	ptr @.tmr.266, ; 266 ('android/view/TextureView')
	ptr @.tmr.267, ; 267 ('android/view/TextureView$SurfaceTextureListener')
	ptr @.tmr.268, ; 268 ('android/view/ViewConfiguration')
	ptr @.tmr.269, ; 269 ('android/view/ViewGroup')
	ptr @.tmr.270, ; 270 ('android/view/ViewGroup$LayoutParams')
	ptr @.tmr.271, ; 271 ('android/view/ViewGroup$MarginLayoutParams')
	ptr @.tmr.272, ; 272 ('android/view/ViewGroup$OnHierarchyChangeListener')
	ptr @.tmr.273, ; 273 ('mono/android/view/ViewGroup_OnHierarchyChangeListenerImplementor')
	ptr @.tmr.274, ; 274 ('android/view/ViewPropertyAnimator')
	ptr @.tmr.275, ; 275 ('android/view/ViewStructure')
	ptr @.tmr.276, ; 276 ('android/view/WindowInsets')
	ptr @.tmr.277, ; 277 ('android/view/WindowInsetsAnimation')
	ptr @.tmr.278, ; 278 ('android/view/WindowInsetsAnimation$Bounds')
	ptr @.tmr.279, ; 279 ('android/view/WindowMetrics')
	ptr @.tmr.280, ; 280 ('android/view/contentcapture/ContentCaptureSession')
	ptr @.tmr.281, ; 281 ('android/view/autofill/AutofillId')
	ptr @.tmr.282, ; 282 ('android/view/animation/Animation')
	ptr @.tmr.283, ; 283 ('android/view/animation/Animation$AnimationListener')
	ptr @.tmr.284, ; 284 ('mono/android/view/animation/Animation_AnimationListenerImplementor')
	ptr @.tmr.285, ; 285 ('android/view/animation/AnimationSet')
	ptr @.tmr.286, ; 286 ('android/view/animation/AnimationUtils')
	ptr @.tmr.287, ; 287 ('android/view/animation/BaseInterpolator')
	ptr @.tmr.288, ; 288 ('android/view/animation/DecelerateInterpolator')
	ptr @.tmr.289, ; 289 ('android/view/animation/Interpolator')
	ptr @.tmr.290, ; 290 ('android/view/animation/LinearInterpolator')
	ptr @.tmr.291, ; 291 ('android/view/inputmethod/InputMethodManager')
	ptr @.tmr.292, ; 292 ('android/view/accessibility/AccessibilityEvent')
	ptr @.tmr.293, ; 293 ('android/view/accessibility/AccessibilityNodeInfo')
	ptr @.tmr.294, ; 294 ('android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo')
	ptr @.tmr.295, ; 295 ('android/view/accessibility/AccessibilityRecord')
	ptr @.tmr.296, ; 296 ('android/view/accessibility/AccessibilityWindowInfo')
	ptr @.tmr.297, ; 297 ('mono/android/runtime/InputStreamAdapter')
	ptr @.tmr.298, ; 298 ('mono/android/runtime/JavaArray')
	ptr @.tmr.299, ; 299 ('java/util/Collection')
	ptr @.tmr.300, ; 300 ('java/util/HashMap')
	ptr @.tmr.301, ; 301 ('java/util/ArrayList')
	ptr @.tmr.302, ; 302 ('mono/android/runtime/JavaObject')
	ptr @.tmr.303, ; 303 ('android/runtime/JavaProxyThrowable')
	ptr @.tmr.304, ; 304 ('java/util/HashSet')
	ptr @.tmr.305, ; 305 ('mono/android/runtime/OutputStreamAdapter')
	ptr @.tmr.306, ; 306 ('android/runtime/XmlReaderPullParser')
	ptr @.tmr.307, ; 307 ('android/net/Uri')
	ptr @.tmr.308, ; 308 ('android/graphics/Bitmap')
	ptr @.tmr.309, ; 309 ('android/graphics/Bitmap$CompressFormat')
	ptr @.tmr.310, ; 310 ('android/graphics/Bitmap$Config')
	ptr @.tmr.311, ; 311 ('android/graphics/Canvas')
	ptr @.tmr.312, ; 312 ('android/graphics/BitmapFactory')
	ptr @.tmr.313, ; 313 ('android/graphics/BitmapShader')
	ptr @.tmr.314, ; 314 ('android/graphics/BlendMode')
	ptr @.tmr.315, ; 315 ('android/graphics/BlurMaskFilter')
	ptr @.tmr.316, ; 316 ('android/graphics/BlurMaskFilter$Blur')
	ptr @.tmr.317, ; 317 ('android/graphics/ColorFilter')
	ptr @.tmr.318, ; 318 ('android/graphics/Color')
	ptr @.tmr.319, ; 319 ('android/graphics/DashPathEffect')
	ptr @.tmr.320, ; 320 ('android/graphics/Insets')
	ptr @.tmr.321, ; 321 ('android/graphics/LinearGradient')
	ptr @.tmr.322, ; 322 ('android/graphics/MaskFilter')
	ptr @.tmr.323, ; 323 ('android/graphics/Matrix')
	ptr @.tmr.324, ; 324 ('android/graphics/Paint')
	ptr @.tmr.325, ; 325 ('android/graphics/Paint$Cap')
	ptr @.tmr.326, ; 326 ('android/graphics/Paint$FontMetrics')
	ptr @.tmr.327, ; 327 ('android/graphics/Paint$FontMetricsInt')
	ptr @.tmr.328, ; 328 ('android/graphics/Paint$Join')
	ptr @.tmr.329, ; 329 ('android/graphics/Paint$Style')
	ptr @.tmr.330, ; 330 ('android/graphics/Path')
	ptr @.tmr.331, ; 331 ('android/graphics/Path$Direction')
	ptr @.tmr.332, ; 332 ('android/graphics/Path$FillType')
	ptr @.tmr.333, ; 333 ('android/graphics/PathEffect')
	ptr @.tmr.334, ; 334 ('android/graphics/Point')
	ptr @.tmr.335, ; 335 ('android/graphics/PointF')
	ptr @.tmr.336, ; 336 ('android/graphics/PorterDuff')
	ptr @.tmr.337, ; 337 ('android/graphics/PorterDuff$Mode')
	ptr @.tmr.338, ; 338 ('android/graphics/PorterDuffXfermode')
	ptr @.tmr.339, ; 339 ('android/graphics/RadialGradient')
	ptr @.tmr.340, ; 340 ('android/graphics/RecordingCanvas')
	ptr @.tmr.341, ; 341 ('android/graphics/Rect')
	ptr @.tmr.342, ; 342 ('android/graphics/RectF')
	ptr @.tmr.343, ; 343 ('android/graphics/Region')
	ptr @.tmr.344, ; 344 ('android/graphics/Region$Op')
	ptr @.tmr.345, ; 345 ('android/graphics/RenderEffect')
	ptr @.tmr.346, ; 346 ('android/graphics/RenderNode')
	ptr @.tmr.347, ; 347 ('android/graphics/Shader')
	ptr @.tmr.348, ; 348 ('android/graphics/Shader$TileMode')
	ptr @.tmr.349, ; 349 ('android/graphics/SurfaceTexture')
	ptr @.tmr.350, ; 350 ('android/graphics/Typeface')
	ptr @.tmr.351, ; 351 ('android/graphics/Xfermode')
	ptr @.tmr.352, ; 352 ('android/graphics/drawable/Drawable')
	ptr @.tmr.353, ; 353 ('android/graphics/drawable/Drawable$ConstantState')
	ptr @.tmr.354, ; 354 ('android/graphics/drawable/DrawableContainer')
	ptr @.tmr.355, ; 355 ('android/graphics/drawable/InsetDrawable')
	ptr @.tmr.356, ; 356 ('android/graphics/drawable/LayerDrawable')
	ptr @.tmr.357, ; 357 ('android/graphics/drawable/AnimationDrawable')
	ptr @.tmr.358, ; 358 ('android/graphics/drawable/BitmapDrawable')
	ptr @.tmr.359, ; 359 ('android/graphics/drawable/ColorDrawable')
	ptr @.tmr.360, ; 360 ('android/graphics/drawable/DrawableWrapper')
	ptr @.tmr.361, ; 361 ('android/graphics/drawable/GradientDrawable')
	ptr @.tmr.362, ; 362 ('android/graphics/drawable/GradientDrawable$Orientation')
	ptr @.tmr.363, ; 363 ('android/graphics/drawable/Animatable')
	ptr @.tmr.364, ; 364 ('android/graphics/drawable/Icon')
	ptr @.tmr.365, ; 365 ('android/graphics/drawable/PaintDrawable')
	ptr @.tmr.366, ; 366 ('android/graphics/drawable/RippleDrawable')
	ptr @.tmr.367, ; 367 ('android/graphics/drawable/ShapeDrawable')
	ptr @.tmr.368, ; 368 ('android/graphics/drawable/ShapeDrawable$ShaderFactory')
	ptr @.tmr.369, ; 369 ('android/graphics/drawable/StateListDrawable')
	ptr @.tmr.370, ; 370 ('android/graphics/drawable/shapes/OvalShape')
	ptr @.tmr.371, ; 371 ('android/graphics/drawable/shapes/RectShape')
	ptr @.tmr.372, ; 372 ('android/graphics/drawable/shapes/Shape')
	ptr @.tmr.373, ; 373 ('android/content/ContentProvider')
	ptr @.tmr.374, ; 374 ('android/content/ContentValues')
	ptr @.tmr.375, ; 375 ('android/content/Context')
	ptr @.tmr.376, ; 376 ('android/content/Intent')
	ptr @.tmr.377, ; 377 ('android/content/BroadcastReceiver')
	ptr @.tmr.378, ; 378 ('android/content/ClipData')
	ptr @.tmr.379, ; 379 ('android/content/ClipData$Item')
	ptr @.tmr.380, ; 380 ('android/content/ClipDescription')
	ptr @.tmr.381, ; 381 ('android/content/ComponentName')
	ptr @.tmr.382, ; 382 ('android/content/ContentResolver')
	ptr @.tmr.383, ; 383 ('android/content/ContextWrapper')
	ptr @.tmr.384, ; 384 ('android/content/DialogInterface$OnCancelListener')
	ptr @.tmr.385, ; 385 ('mono/android/content/DialogInterface_OnCancelListenerImplementor')
	ptr @.tmr.386, ; 386 ('android/content/DialogInterface$OnClickListener')
	ptr @.tmr.387, ; 387 ('mono/android/content/DialogInterface_OnClickListenerImplementor')
	ptr @.tmr.388, ; 388 ('android/content/DialogInterface$OnDismissListener')
	ptr @.tmr.389, ; 389 ('mono/android/content/DialogInterface_OnDismissListenerImplementor')
	ptr @.tmr.390, ; 390 ('android/content/DialogInterface$OnKeyListener')
	ptr @.tmr.391, ; 391 ('android/content/DialogInterface$OnMultiChoiceClickListener')
	ptr @.tmr.392, ; 392 ('android/content/DialogInterface$OnShowListener')
	ptr @.tmr.393, ; 393 ('mono/android/content/DialogInterface_OnShowListenerImplementor')
	ptr @.tmr.394, ; 394 ('android/content/DialogInterface')
	ptr @.tmr.395, ; 395 ('android/content/IntentFilter')
	ptr @.tmr.396, ; 396 ('android/content/IntentSender')
	ptr @.tmr.397, ; 397 ('android/content/SharedPreferences$Editor')
	ptr @.tmr.398, ; 398 ('android/content/SharedPreferences$OnSharedPreferenceChangeListener')
	ptr @.tmr.399, ; 399 ('android/content/SharedPreferences')
	ptr @.tmr.400, ; 400 ('android/content/res/XmlResourceParser')
	ptr @.tmr.401, ; 401 ('android/content/res/AssetManager')
	ptr @.tmr.402, ; 402 ('android/content/res/ColorStateList')
	ptr @.tmr.403, ; 403 ('android/content/res/Configuration')
	ptr @.tmr.404, ; 404 ('android/content/res/Resources')
	ptr @.tmr.405, ; 405 ('android/content/res/Resources$Theme')
	ptr @.tmr.406, ; 406 ('android/content/res/TypedArray')
	ptr @.tmr.407, ; 407 ('android/content/pm/PackageManager')
	ptr @.tmr.408, ; 408 ('android/content/pm/ApplicationInfo')
	ptr @.tmr.409, ; 409 ('android/content/pm/ConfigurationInfo')
	ptr @.tmr.410, ; 410 ('android/content/pm/PackageInfo')
	ptr @.tmr.411, ; 411 ('android/content/pm/PackageItemInfo')
	ptr @.tmr.412, ; 412 ('android/content/pm/ShortcutInfo')
	ptr @.tmr.413, ; 413 ('android/content/pm/ShortcutInfo$Builder')
	ptr @.tmr.414, ; 414 ('android/content/pm/ShortcutManager')
	ptr @.tmr.415, ; 415 ('android/content/pm/Signature')
	ptr @.tmr.416, ; 416 ('android/app/Activity')
	ptr @.tmr.417, ; 417 ('android/app/ActivityManager')
	ptr @.tmr.418, ; 418 ('android/app/AlertDialog')
	ptr @.tmr.419, ; 419 ('android/app/AlertDialog$Builder')
	ptr @.tmr.420, ; 420 ('android/app/Application')
	ptr @.tmr.421, ; 421 ('android/app/Application$ActivityLifecycleCallbacks')
	ptr @.tmr.422, ; 422 ('android/app/DatePickerDialog')
	ptr @.tmr.423, ; 423 ('android/app/DatePickerDialog$OnDateSetListener')
	ptr @.tmr.424, ; 424 ('mono/android/app/DatePickerDialog_OnDateSetListenerImplementor')
	ptr @.tmr.425, ; 425 ('android/app/Dialog')
	ptr @.tmr.426, ; 426 ('android/app/TimePickerDialog')
	ptr @.tmr.427, ; 427 ('android/app/TimePickerDialog$OnTimeSetListener')
	ptr @.tmr.428, ; 428 ('mono/android/app/TimePickerDialog_OnTimeSetListenerImplementor')
	ptr @.tmr.429, ; 429 ('android/app/UiModeManager')
	ptr @.tmr.430, ; 430 ('android/app/PendingIntent')
	ptr @.tmr.431, ; 431 ('android/app/SearchableInfo')
	ptr @.tmr.432, ; 432 ('android/app/Service')
	ptr @.tmr.433, ; 433 ('java/text/DateFormat')
	ptr @.tmr.434, ; 434 ('java/text/SimpleDateFormat')
	ptr @.tmr.435, ; 435 ('java/text/Format')
	ptr @.tmr.436, ; 436 ('java/net/ConnectException')
	ptr @.tmr.437, ; 437 ('java/net/HttpURLConnection')
	ptr @.tmr.438, ; 438 ('java/net/InetSocketAddress')
	ptr @.tmr.439, ; 439 ('java/net/ProtocolException')
	ptr @.tmr.440, ; 440 ('java/net/Proxy')
	ptr @.tmr.441, ; 441 ('java/net/Proxy$Type')
	ptr @.tmr.442, ; 442 ('java/net/SocketAddress')
	ptr @.tmr.443, ; 443 ('java/net/SocketException')
	ptr @.tmr.444, ; 444 ('java/net/SocketTimeoutException')
	ptr @.tmr.445, ; 445 ('java/net/UnknownServiceException')
	ptr @.tmr.446, ; 446 ('java/net/URL')
	ptr @.tmr.447, ; 447 ('java/net/URLConnection')
	ptr @.tmr.448, ; 448 ('java/security/Key')
	ptr @.tmr.449, ; 449 ('java/security/Principal')
	ptr @.tmr.450, ; 450 ('java/security/PrivateKey')
	ptr @.tmr.451, ; 451 ('java/security/KeyFactory')
	ptr @.tmr.452, ; 452 ('java/security/KeyStore')
	ptr @.tmr.453, ; 453 ('java/security/SecureRandom')
	ptr @.tmr.454, ; 454 ('java/security/spec/EncodedKeySpec')
	ptr @.tmr.455, ; 455 ('java/security/spec/KeySpec')
	ptr @.tmr.456, ; 456 ('java/security/spec/PKCS8EncodedKeySpec')
	ptr @.tmr.457, ; 457 ('java/security/cert/Certificate')
	ptr @.tmr.458, ; 458 ('java/nio/Buffer')
	ptr @.tmr.459, ; 459 ('java/nio/FloatBuffer')
	ptr @.tmr.460, ; 460 ('java/nio/IntBuffer')
	ptr @.tmr.461, ; 461 ('java/nio/channels/FileChannel')
	ptr @.tmr.462, ; 462 ('java/nio/channels/spi/AbstractInterruptibleChannel')
	ptr @.tmr.463, ; 463 ('java/io/File')
	ptr @.tmr.464, ; 464 ('java/io/FileDescriptor')
	ptr @.tmr.465, ; 465 ('java/io/FileInputStream')
	ptr @.tmr.466, ; 466 ('java/io/FileNotFoundException')
	ptr @.tmr.467, ; 467 ('java/io/Closeable')
	ptr @.tmr.468, ; 468 ('java/io/InputStream')
	ptr @.tmr.469, ; 469 ('java/io/InterruptedIOException')
	ptr @.tmr.470, ; 470 ('java/io/IOException')
	ptr @.tmr.471, ; 471 ('java/io/Serializable')
	ptr @.tmr.472, ; 472 ('java/io/OutputStream')
	ptr @.tmr.473, ; 473 ('java/io/PrintWriter')
	ptr @.tmr.474, ; 474 ('java/io/RandomAccessFile')
	ptr @.tmr.475, ; 475 ('java/io/Reader')
	ptr @.tmr.476, ; 476 ('java/io/Writer')
	ptr @.tmr.477, ; 477 ('java/util/List')
	ptr @.tmr.478, ; 478 ('java/util/AbstractCollection')
	ptr @.tmr.479, ; 479 ('java/util/AbstractSet')
	ptr @.tmr.480, ; 480 ('java/util/Comparator')
	ptr @.tmr.481, ; 481 ('java/util/Enumeration')
	ptr @.tmr.482, ; 482 ('java/util/Iterator')
	ptr @.tmr.483, ; 483 ('java/util/ListIterator')
	ptr @.tmr.484, ; 484 ('java/util/SequencedCollection')
	ptr @.tmr.485, ; 485 ('java/util/Set')
	ptr @.tmr.486, ; 486 ('java/util/Spliterator')
	ptr @.tmr.487, ; 487 ('java/util/Locale')
	ptr @.tmr.488, ; 488 ('java/util/Random')
	ptr @.tmr.489, ; 489 ('java/util/function/Consumer')
	ptr @.tmr.490, ; 490 ('java/util/function/Function')
	ptr @.tmr.491, ; 491 ('java/util/function/IntConsumer')
	ptr @.tmr.492, ; 492 ('java/util/function/IntFunction')
	ptr @.tmr.493, ; 493 ('java/util/function/Predicate')
	ptr @.tmr.494, ; 494 ('java/util/function/ToDoubleFunction')
	ptr @.tmr.495, ; 495 ('java/util/function/ToIntFunction')
	ptr @.tmr.496, ; 496 ('java/util/function/ToLongFunction')
	ptr @.tmr.497, ; 497 ('java/util/function/UnaryOperator')
	ptr @.tmr.498, ; 498 ('java/util/concurrent/Executor')
	ptr @.tmr.499, ; 499 ('java/util/concurrent/Future')
	ptr @.tmr.500, ; 500 ('java/util/concurrent/Future$State')
	ptr @.tmr.501, ; 501 ('java/util/concurrent/TimeUnit')
	ptr @.tmr.502, ; 502 ('java/lang/Boolean')
	ptr @.tmr.503, ; 503 ('java/lang/Byte')
	ptr @.tmr.504, ; 504 ('java/lang/Character')
	ptr @.tmr.505, ; 505 ('java/lang/Class')
	ptr @.tmr.506, ; 506 ('java/lang/ClassNotFoundException')
	ptr @.tmr.507, ; 507 ('java/lang/Double')
	ptr @.tmr.508, ; 508 ('java/lang/Exception')
	ptr @.tmr.509, ; 509 ('java/lang/Float')
	ptr @.tmr.510, ; 510 ('java/lang/CharSequence')
	ptr @.tmr.511, ; 511 ('java/lang/Integer')
	ptr @.tmr.512, ; 512 ('java/lang/Long')
	ptr @.tmr.513, ; 513 ('java/lang/Object')
	ptr @.tmr.514, ; 514 ('mono/java/lang/Runnable')
	ptr @.tmr.515, ; 515 ('java/lang/RuntimeException')
	ptr @.tmr.516, ; 516 ('java/lang/Short')
	ptr @.tmr.517, ; 517 ('java/lang/String')
	ptr @.tmr.518, ; 518 ('java/lang/StringBuilder')
	ptr @.tmr.519, ; 519 ('java/lang/Thread')
	ptr @.tmr.520, ; 520 ('mono/java/lang/RunnableImplementor')
	ptr @.tmr.521, ; 521 ('java/lang/Throwable')
	ptr @.tmr.522, ; 522 ('java/lang/AbstractStringBuilder')
	ptr @.tmr.523, ; 523 ('java/lang/ClassCastException')
	ptr @.tmr.524, ; 524 ('java/lang/ClassLoader')
	ptr @.tmr.525, ; 525 ('java/lang/Enum')
	ptr @.tmr.526, ; 526 ('java/lang/Error')
	ptr @.tmr.527, ; 527 ('java/lang/Appendable')
	ptr @.tmr.528, ; 528 ('java/lang/AutoCloseable')
	ptr @.tmr.529, ; 529 ('java/lang/Iterable')
	ptr @.tmr.530, ; 530 ('java/lang/IllegalArgumentException')
	ptr @.tmr.531, ; 531 ('java/lang/IllegalStateException')
	ptr @.tmr.532, ; 532 ('java/lang/IndexOutOfBoundsException')
	ptr @.tmr.533, ; 533 ('java/lang/Runnable')
	ptr @.tmr.534, ; 534 ('java/lang/LinkageError')
	ptr @.tmr.535, ; 535 ('java/lang/NoClassDefFoundError')
	ptr @.tmr.536, ; 536 ('java/lang/NullPointerException')
	ptr @.tmr.537, ; 537 ('java/lang/Number')
	ptr @.tmr.538, ; 538 ('java/lang/ReflectiveOperationException')
	ptr @.tmr.539, ; 539 ('java/lang/SecurityException')
	ptr @.tmr.540, ; 540 ('java/lang/StackTraceElement')
	ptr @.tmr.541, ; 541 ('java/lang/UnsupportedOperationException')
	ptr @.tmr.542, ; 542 ('java/lang/Void')
	ptr @.tmr.543, ; 543 ('java/lang/annotation/Annotation')
	ptr @.tmr.544, ; 544 ('mono/android/TypeManager')
	ptr @.tmr.545, ; 545 ('androidx/activity/BackEventCompat')
	ptr @.tmr.546, ; 546 ('androidx/activity/ComponentActivity')
	ptr @.tmr.547, ; 547 ('androidx/activity/ComponentDialog')
	ptr @.tmr.548, ; 548 ('androidx/activity/FullyDrawnReporter')
	ptr @.tmr.549, ; 549 ('androidx/activity/OnBackPressedCallback')
	ptr @.tmr.550, ; 550 ('androidx/activity/OnBackPressedDispatcher')
	ptr @.tmr.551, ; 551 ('androidx/activity/result/ActivityResultLauncher')
	ptr @.tmr.552, ; 552 ('androidx/activity/result/ActivityResultRegistry')
	ptr @.tmr.553, ; 553 ('androidx/activity/result/ActivityResultCallback')
	ptr @.tmr.554, ; 554 ('androidx/activity/result/PickVisualMediaRequest')
	ptr @.tmr.555, ; 555 ('androidx/activity/result/contract/ActivityResultContract')
	ptr @.tmr.556, ; 556 ('androidx/activity/result/contract/ActivityResultContract$SynchronousResult')
	ptr @.tmr.557, ; 557 ('androidx/activity/result/contract/ActivityResultContracts')
	ptr @.tmr.558, ; 558 ('androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia')
	ptr @.tmr.559, ; 559 ('androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia')
	ptr @.tmr.560, ; 560 ('androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab')
	ptr @.tmr.561, ; 561 ('androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType')
	ptr @.tmr.562, ; 562 ('androidx/activity/contextaware/OnContextAvailableListener')
	ptr @.tmr.563, ; 563 ('mono/androidx/activity/contextaware/OnContextAvailableListenerImplementor')
	ptr @.tmr.564, ; 564 ('androidx/navigation/fragment/FragmentNavigator')
	ptr @.tmr.565, ; 565 ('androidx/navigation/fragment/FragmentNavigator$Destination')
	ptr @.tmr.566, ; 566 ('androidx/navigation/fragment/NavHostFragment')
	ptr @.tmr.567, ; 567 ('androidx/navigation/NavDirections')
	ptr @.tmr.568, ; 568 ('androidx/navigation/NavAction')
	ptr @.tmr.569, ; 569 ('androidx/navigation/NavArgument')
	ptr @.tmr.570, ; 570 ('androidx/navigation/NavBackStackEntry')
	ptr @.tmr.571, ; 571 ('androidx/navigation/NavDeepLink')
	ptr @.tmr.572, ; 572 ('androidx/navigation/NavDeepLinkRequest')
	ptr @.tmr.573, ; 573 ('androidx/navigation/NavDestination')
	ptr @.tmr.574, ; 574 ('androidx/navigation/NavDestination$DeepLinkMatch')
	ptr @.tmr.575, ; 575 ('androidx/navigation/NavGraph')
	ptr @.tmr.576, ; 576 ('androidx/navigation/NavGraphNavigator')
	ptr @.tmr.577, ; 577 ('androidx/navigation/Navigator')
	ptr @.tmr.578, ; 578 ('androidx/navigation/Navigator$Extras')
	ptr @.tmr.579, ; 579 ('androidx/navigation/NavigatorProvider')
	ptr @.tmr.580, ; 580 ('androidx/navigation/NavigatorState')
	ptr @.tmr.581, ; 581 ('androidx/navigation/NavOptions')
	ptr @.tmr.582, ; 582 ('androidx/navigation/NavType')
	ptr @.tmr.583, ; 583 ('androidx/navigation/internal/NavContext')
	ptr @.tmr.584, ; 584 ('androidx/swiperefreshlayout/widget/SwipeRefreshLayout')
	ptr @.tmr.585, ; 585 ('androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback')
	ptr @.tmr.586, ; 586 ('androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener')
	ptr @.tmr.587, ; 587 ('mono/androidx/swiperefreshlayout/widget/SwipeRefreshLayout_OnRefreshListenerImplementor')
	ptr @.tmr.588, ; 588 ('androidx/navigation/ui/AppBarConfiguration')
	ptr @.tmr.589, ; 589 ('androidx/navigation/ui/AppBarConfiguration$Builder')
	ptr @.tmr.590, ; 590 ('androidx/navigation/ui/AppBarConfiguration$OnNavigateUpListener')
	ptr @.tmr.591, ; 591 ('androidx/navigation/ui/NavigationUI')
	ptr @.tmr.592, ; 592 ('androidx/cursoradapter/widget/CursorAdapter')
	ptr @.tmr.593, ; 593 ('androidx/lifecycle/ViewModelStoreOwner')
	ptr @.tmr.594, ; 594 ('androidx/lifecycle/ViewModel')
	ptr @.tmr.595, ; 595 ('androidx/lifecycle/ViewModelProvider')
	ptr @.tmr.596, ; 596 ('androidx/lifecycle/ViewModelProvider$Factory$Companion')
	ptr @.tmr.597, ; 597 ('androidx/lifecycle/ViewModelProvider$Factory')
	ptr @.tmr.598, ; 598 ('androidx/lifecycle/ViewModelStore')
	ptr @.tmr.599, ; 599 ('androidx/lifecycle/viewmodel/CreationExtras')
	ptr @.tmr.600, ; 600 ('androidx/lifecycle/viewmodel/CreationExtras$Key')
	ptr @.tmr.601, ; 601 ('androidx/lifecycle/viewmodel/ViewModelInitializer')
	ptr @.tmr.602, ; 602 ('androidx/cardview/widget/CardView')
	ptr @.tmr.603, ; 603 ('androidx/constraintlayout/widget/ConstraintAttribute')
	ptr @.tmr.604, ; 604 ('androidx/constraintlayout/widget/ConstraintAttribute$AttributeType')
	ptr @.tmr.605, ; 605 ('androidx/constraintlayout/widget/ConstraintHelper')
	ptr @.tmr.606, ; 606 ('androidx/constraintlayout/widget/ConstraintLayout')
	ptr @.tmr.607, ; 607 ('androidx/constraintlayout/widget/ConstraintLayout$LayoutParams')
	ptr @.tmr.608, ; 608 ('androidx/constraintlayout/widget/ConstraintLayout$ValueModifier')
	ptr @.tmr.609, ; 609 ('androidx/constraintlayout/widget/ConstraintLayoutStates')
	ptr @.tmr.610, ; 610 ('androidx/constraintlayout/widget/Constraints')
	ptr @.tmr.611, ; 611 ('androidx/constraintlayout/widget/ConstraintsChangedListener')
	ptr @.tmr.612, ; 612 ('androidx/constraintlayout/widget/ConstraintSet')
	ptr @.tmr.613, ; 613 ('androidx/constraintlayout/widget/ConstraintSet$Constraint')
	ptr @.tmr.614, ; 614 ('androidx/constraintlayout/widget/ConstraintSet$Layout')
	ptr @.tmr.615, ; 615 ('androidx/constraintlayout/widget/ConstraintSet$Motion')
	ptr @.tmr.616, ; 616 ('androidx/constraintlayout/widget/ConstraintSet$PropertySet')
	ptr @.tmr.617, ; 617 ('androidx/constraintlayout/widget/ConstraintSet$Transform')
	ptr @.tmr.618, ; 618 ('androidx/constraintlayout/widget/SharedValues')
	ptr @.tmr.619, ; 619 ('androidx/constraintlayout/widget/SharedValues$SharedValuesListener')
	ptr @.tmr.620, ; 620 ('androidx/constraintlayout/motion/utils/ViewSpline')
	ptr @.tmr.621, ; 621 ('androidx/constraintlayout/motion/utils/ViewState')
	ptr @.tmr.622, ; 622 ('androidx/constraintlayout/motion/widget/MotionLayout')
	ptr @.tmr.623, ; 623 ('androidx/constraintlayout/motion/widget/MotionLayout$MotionTracker')
	ptr @.tmr.624, ; 624 ('androidx/constraintlayout/motion/widget/MotionLayout$TransitionListener')
	ptr @.tmr.625, ; 625 ('mono/androidx/constraintlayout/motion/widget/MotionLayout_TransitionListenerImplementor')
	ptr @.tmr.626, ; 626 ('androidx/constraintlayout/motion/widget/DesignTool')
	ptr @.tmr.627, ; 627 ('androidx/constraintlayout/motion/widget/Key')
	ptr @.tmr.628, ; 628 ('androidx/constraintlayout/motion/widget/KeyFrames')
	ptr @.tmr.629, ; 629 ('androidx/constraintlayout/motion/widget/MotionController')
	ptr @.tmr.630, ; 630 ('androidx/constraintlayout/motion/widget/MotionScene')
	ptr @.tmr.631, ; 631 ('androidx/constraintlayout/motion/widget/MotionScene$Transition')
	ptr @.tmr.632, ; 632 ('androidx/constraintlayout/motion/widget/MotionScene$Transition$TransitionOnClick')
	ptr @.tmr.633, ; 633 ('androidx/constraintlayout/motion/widget/OnSwipe')
	ptr @.tmr.634, ; 634 ('crc643f2b18b2570eaa5a/PlatformGraphicsView')
	ptr @.tmr.635, ; 635 ('crc6468b6408a11370c2f/WebAuthenticatorIntermediateActivity')
	ptr @.tmr.636, ; 636 ('microsoft/maui/essentials/fileProvider')
	ptr @.tmr.637, ; 637 ('crc64e53d2f592022988e/ConnectivityBroadcastReceiver')
	ptr @.tmr.638, ; 638 ('crc64ba438d8f48cf7e75/ActivityResultCallback_1')
	ptr @.tmr.639, ; 639 ('crc64ba438d8f48cf7e75/ActivityLifecycleContextListener')
	ptr @.tmr.640, ; 640 ('crc64ba438d8f48cf7e75/IntermediateActivity')
	ptr @.tmr.641, ; 641 ('crc640a8d9a12ddbf2cf2/DeviceDisplayImplementation_Listener')
	ptr @.tmr.642, ; 642 ('crc640a8d9a12ddbf2cf2/BatteryBroadcastReceiver')
	ptr @.tmr.643, ; 643 ('crc640a8d9a12ddbf2cf2/EnergySaverBroadcastReceiver')
	ptr @.tmr.644, ; 644 ('androidx/loader/content/Loader')
	ptr @.tmr.645, ; 645 ('androidx/loader/content/Loader$OnLoadCanceledListener')
	ptr @.tmr.646, ; 646 ('androidx/loader/content/Loader$OnLoadCompleteListener')
	ptr @.tmr.647, ; 647 ('androidx/loader/app/LoaderManager')
	ptr @.tmr.648, ; 648 ('androidx/loader/app/LoaderManager$LoaderCallbacks')
	ptr @.tmr.649, ; 649 ('androidx/lifecycle/Observer')
	ptr @.tmr.650, ; 650 ('androidx/lifecycle/LiveData')
	ptr @.tmr.651, ; 651 ('androidx/lifecycle/MutableLiveData')
	ptr @.tmr.652, ; 652 ('androidx/navigation/NavController')
	ptr @.tmr.653, ; 653 ('androidx/navigation/NavController$OnDestinationChangedListener')
	ptr @.tmr.654, ; 654 ('mono/androidx/navigation/NavController_OnDestinationChangedListenerImplementor')
	ptr @.tmr.655, ; 655 ('androidx/navigation/NavDeepLinkBuilder')
	ptr @.tmr.656, ; 656 ('androidx/navigation/NavHostController')
	ptr @.tmr.657, ; 657 ('androidx/navigation/NavInflater')
	ptr @.tmr.658, ; 658 ('androidx/customview/widget/Openable')
	ptr @.tmr.659, ; 659 ('crc6411dcdb7368f69a57/MainActivity')
	ptr @.tmr.660, ; 660 ('crc6411dcdb7368f69a57/MainApplication')
	ptr @.tmr.661, ; 661 ('androidx/core/util/Consumer')
	ptr @.tmr.662, ; 662 ('androidx/core/util/Predicate')
	ptr @.tmr.663, ; 663 ('androidx/core/util/Pair')
	ptr @.tmr.664, ; 664 ('androidx/core/os/LocaleListCompat')
	ptr @.tmr.665, ; 665 ('androidx/core/internal/view/SupportMenuItem')
	ptr @.tmr.666, ; 666 ('androidx/core/graphics/ColorUtils')
	ptr @.tmr.667, ; 667 ('androidx/core/graphics/Insets')
	ptr @.tmr.668, ; 668 ('androidx/core/graphics/drawable/DrawableCompat')
	ptr @.tmr.669, ; 669 ('androidx/core/content/ContextCompat')
	ptr @.tmr.670, ; 670 ('androidx/core/content/FileProvider')
	ptr @.tmr.671, ; 671 ('androidx/core/content/pm/PackageInfoCompat')
	ptr @.tmr.672, ; 672 ('androidx/core/app/ActivityOptionsCompat')
	ptr @.tmr.673, ; 673 ('androidx/core/app/ComponentActivity')
	ptr @.tmr.674, ; 674 ('androidx/core/app/ComponentActivity$ExtraData')
	ptr @.tmr.675, ; 675 ('androidx/core/app/SharedElementCallback')
	ptr @.tmr.676, ; 676 ('androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener')
	ptr @.tmr.677, ; 677 ('androidx/core/app/TaskStackBuilder')
	ptr @.tmr.678, ; 678 ('androidx/core/widget/NestedScrollView')
	ptr @.tmr.679, ; 679 ('androidx/core/widget/NestedScrollView$OnScrollChangeListener')
	ptr @.tmr.680, ; 680 ('mono/androidx/core/widget/NestedScrollView_OnScrollChangeListenerImplementor')
	ptr @.tmr.681, ; 681 ('androidx/core/widget/CompoundButtonCompat')
	ptr @.tmr.682, ; 682 ('androidx/core/widget/TextViewCompat')
	ptr @.tmr.683, ; 683 ('androidx/core/view/AccessibilityDelegateCompat')
	ptr @.tmr.684, ; 684 ('androidx/core/view/ActionProvider')
	ptr @.tmr.685, ; 685 ('androidx/core/view/ActionProvider$SubUiVisibilityListener')
	ptr @.tmr.686, ; 686 ('mono/androidx/core/view/ActionProvider_SubUiVisibilityListenerImplementor')
	ptr @.tmr.687, ; 687 ('androidx/core/view/ActionProvider$VisibilityListener')
	ptr @.tmr.688, ; 688 ('mono/androidx/core/view/ActionProvider_VisibilityListenerImplementor')
	ptr @.tmr.689, ; 689 ('androidx/core/view/ContentInfoCompat')
	ptr @.tmr.690, ; 690 ('androidx/core/view/DisplayCutoutCompat')
	ptr @.tmr.691, ; 691 ('androidx/core/view/MenuProvider')
	ptr @.tmr.692, ; 692 ('androidx/core/view/OnApplyWindowInsetsListener')
	ptr @.tmr.693, ; 693 ('androidx/core/view/OnReceiveContentListener')
	ptr @.tmr.694, ; 694 ('androidx/core/view/ScrollingView')
	ptr @.tmr.695, ; 695 ('androidx/core/view/ViewPropertyAnimatorListener')
	ptr @.tmr.696, ; 696 ('androidx/core/view/ViewPropertyAnimatorUpdateListener')
	ptr @.tmr.697, ; 697 ('androidx/core/view/WindowInsetsAnimationControlListenerCompat')
	ptr @.tmr.698, ; 698 ('androidx/core/view/MenuItemCompat')
	ptr @.tmr.699, ; 699 ('androidx/core/view/MenuItemCompat$OnActionExpandListener')
	ptr @.tmr.700, ; 700 ('androidx/core/view/PointerIconCompat')
	ptr @.tmr.701, ; 701 ('androidx/core/view/ScaleGestureDetectorCompat')
	ptr @.tmr.702, ; 702 ('androidx/core/view/ViewCompat')
	ptr @.tmr.703, ; 703 ('androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat')
	ptr @.tmr.704, ; 704 ('androidx/core/view/ViewGroupCompat')
	ptr @.tmr.705, ; 705 ('androidx/core/view/ViewPropertyAnimatorCompat')
	ptr @.tmr.706, ; 706 ('androidx/core/view/ViewStructureCompat')
	ptr @.tmr.707, ; 707 ('androidx/core/view/WindowCompat')
	ptr @.tmr.708, ; 708 ('androidx/core/view/WindowInsetsAnimationCompat')
	ptr @.tmr.709, ; 709 ('androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat')
	ptr @.tmr.710, ; 710 ('androidx/core/view/WindowInsetsAnimationCompat$Callback')
	ptr @.tmr.711, ; 711 ('androidx/core/view/WindowInsetsAnimationControllerCompat')
	ptr @.tmr.712, ; 712 ('androidx/core/view/WindowInsetsCompat')
	ptr @.tmr.713, ; 713 ('androidx/core/view/WindowInsetsCompat$Builder')
	ptr @.tmr.714, ; 714 ('androidx/core/view/WindowInsetsCompat$Type')
	ptr @.tmr.715, ; 715 ('androidx/core/view/WindowInsetsControllerCompat')
	ptr @.tmr.716, ; 716 ('androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener')
	ptr @.tmr.717, ; 717 ('mono/androidx/core/view/WindowInsetsControllerCompat_OnControllableInsetsChangedListenerImplementor')
	ptr @.tmr.718, ; 718 ('androidx/core/view/contentcapture/ContentCaptureSessionCompat')
	ptr @.tmr.719, ; 719 ('androidx/core/view/autofill/AutofillIdCompat')
	ptr @.tmr.720, ; 720 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat')
	ptr @.tmr.721, ; 721 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat')
	ptr @.tmr.722, ; 722 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat')
	ptr @.tmr.723, ; 723 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat')
	ptr @.tmr.724, ; 724 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat$RangeInfoCompat')
	ptr @.tmr.725, ; 725 ('androidx/core/view/accessibility/AccessibilityNodeInfoCompat$TouchDelegateInfoCompat')
	ptr @.tmr.726, ; 726 ('androidx/core/view/accessibility/AccessibilityNodeProviderCompat')
	ptr @.tmr.727, ; 727 ('androidx/core/view/accessibility/AccessibilityWindowInfoCompat')
	ptr @.tmr.728, ; 728 ('androidx/core/view/accessibility/AccessibilityViewCommand$CommandArguments')
	ptr @.tmr.729, ; 729 ('androidx/core/view/accessibility/AccessibilityViewCommand')
	ptr @.tmr.730, ; 730 ('androidx/core/text/PrecomputedTextCompat')
	ptr @.tmr.731, ; 731 ('androidx/core/text/PrecomputedTextCompat$Params')
	ptr @.tmr.732, ; 732 ('crc64eaf685e082aef0e5/SKGLViewHandler_MauiSKGLTextureView')
	ptr @.tmr.733, ; 733 ('androidx/appcompat/graphics/drawable/DrawerArrowDrawable')
	ptr @.tmr.734, ; 734 ('androidx/appcompat/widget/Toolbar')
	ptr @.tmr.735, ; 735 ('androidx/appcompat/widget/Toolbar_NavigationOnClickEventDispatcher')
	ptr @.tmr.736, ; 736 ('androidx/appcompat/widget/Toolbar$LayoutParams')
	ptr @.tmr.737, ; 737 ('androidx/appcompat/widget/Toolbar$OnMenuItemClickListener')
	ptr @.tmr.738, ; 738 ('mono/androidx/appcompat/widget/Toolbar_OnMenuItemClickListenerImplementor')
	ptr @.tmr.739, ; 739 ('androidx/appcompat/widget/AppCompatAutoCompleteTextView')
	ptr @.tmr.740, ; 740 ('androidx/appcompat/widget/AppCompatButton')
	ptr @.tmr.741, ; 741 ('androidx/appcompat/widget/AppCompatCheckBox')
	ptr @.tmr.742, ; 742 ('androidx/appcompat/widget/AppCompatEditText')
	ptr @.tmr.743, ; 743 ('androidx/appcompat/widget/AppCompatImageButton')
	ptr @.tmr.744, ; 744 ('androidx/appcompat/widget/AppCompatImageView')
	ptr @.tmr.745, ; 745 ('androidx/appcompat/widget/AppCompatRadioButton')
	ptr @.tmr.746, ; 746 ('androidx/appcompat/widget/AppCompatTextView')
	ptr @.tmr.747, ; 747 ('androidx/appcompat/widget/DecorToolbar')
	ptr @.tmr.748, ; 748 ('androidx/appcompat/widget/LinearLayoutCompat')
	ptr @.tmr.749, ; 749 ('androidx/appcompat/widget/LinearLayoutCompat$LayoutParams')
	ptr @.tmr.750, ; 750 ('androidx/appcompat/widget/ScrollingTabContainerView')
	ptr @.tmr.751, ; 751 ('androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener')
	ptr @.tmr.752, ; 752 ('androidx/appcompat/widget/SearchView')
	ptr @.tmr.753, ; 753 ('androidx/appcompat/widget/SearchView$OnCloseListener')
	ptr @.tmr.754, ; 754 ('mono/androidx/appcompat/widget/SearchView_OnCloseListenerImplementor')
	ptr @.tmr.755, ; 755 ('androidx/appcompat/widget/SearchView$OnQueryTextListener')
	ptr @.tmr.756, ; 756 ('mono/androidx/appcompat/widget/SearchView_OnQueryTextListenerImplementor')
	ptr @.tmr.757, ; 757 ('androidx/appcompat/widget/SearchView$OnSuggestionListener')
	ptr @.tmr.758, ; 758 ('mono/androidx/appcompat/widget/SearchView_OnSuggestionListenerImplementor')
	ptr @.tmr.759, ; 759 ('androidx/appcompat/widget/SwitchCompat')
	ptr @.tmr.760, ; 760 ('androidx/appcompat/widget/TooltipCompat')
	ptr @.tmr.761, ; 761 ('androidx/appcompat/app/AlertDialog')
	ptr @.tmr.762, ; 762 ('androidx/appcompat/app/AlertDialog$Builder')
	ptr @.tmr.763, ; 763 ('androidx/appcompat/app/AlertDialog_IDialogInterfaceOnClickListenerImplementor')
	ptr @.tmr.764, ; 764 ('androidx/appcompat/app/AlertDialog_IDialogInterfaceOnCancelListenerImplementor')
	ptr @.tmr.765, ; 765 ('androidx/appcompat/app/AlertDialog_IDialogInterfaceOnMultiChoiceClickListenerImplementor')
	ptr @.tmr.766, ; 766 ('androidx/appcompat/app/ActionBar')
	ptr @.tmr.767, ; 767 ('androidx/appcompat/app/ActionBar$LayoutParams')
	ptr @.tmr.768, ; 768 ('androidx/appcompat/app/ActionBar$OnMenuVisibilityListener')
	ptr @.tmr.769, ; 769 ('mono/androidx/appcompat/app/ActionBar_OnMenuVisibilityListenerImplementor')
	ptr @.tmr.770, ; 770 ('androidx/appcompat/app/ActionBar$OnNavigationListener')
	ptr @.tmr.771, ; 771 ('androidx/appcompat/app/ActionBar$Tab')
	ptr @.tmr.772, ; 772 ('androidx/appcompat/app/ActionBar$TabListener')
	ptr @.tmr.773, ; 773 ('androidx/appcompat/app/ActionBarDrawerToggle')
	ptr @.tmr.774, ; 774 ('androidx/appcompat/app/ActionBarDrawerToggle$Delegate')
	ptr @.tmr.775, ; 775 ('androidx/appcompat/app/AppCompatActivity')
	ptr @.tmr.776, ; 776 ('androidx/appcompat/app/AppCompatDelegate')
	ptr @.tmr.777, ; 777 ('androidx/appcompat/app/AppCompatDialog')
	ptr @.tmr.778, ; 778 ('androidx/appcompat/app/AppCompatCallback')
	ptr @.tmr.779, ; 779 ('androidx/appcompat/view/ActionMode')
	ptr @.tmr.780, ; 780 ('androidx/appcompat/view/ActionMode$Callback')
	ptr @.tmr.781, ; 781 ('androidx/appcompat/view/menu/MenuBuilder')
	ptr @.tmr.782, ; 782 ('androidx/appcompat/view/menu/MenuBuilder$Callback')
	ptr @.tmr.783, ; 783 ('androidx/appcompat/view/menu/MenuPresenter$Callback')
	ptr @.tmr.784, ; 784 ('androidx/appcompat/view/menu/MenuPresenter')
	ptr @.tmr.785, ; 785 ('androidx/appcompat/view/menu/MenuView')
	ptr @.tmr.786, ; 786 ('androidx/appcompat/view/menu/MenuItemImpl')
	ptr @.tmr.787, ; 787 ('androidx/appcompat/view/menu/SubMenuBuilder')
	ptr @.tmr.788, ; 788 ('crc6488302ad6e9e4df1a/ImageLoaderResultCallback')
	ptr @.tmr.789, ; 789 ('crc6488302ad6e9e4df1a/ImageLoaderCallback')
	ptr @.tmr.790, ; 790 ('crc6488302ad6e9e4df1a/ImageLoaderCallbackBase_1')
	ptr @.tmr.791, ; 791 ('crc6488302ad6e9e4df1a/MauiAppCompatActivity')
	ptr @.tmr.792, ; 792 ('crc6488302ad6e9e4df1a/MauiAppCompatActivity_PredictiveBackCallback')
	ptr @.tmr.793, ; 793 ('crc6488302ad6e9e4df1a/MauiApplication')
	ptr @.tmr.794, ; 794 ('crc6488302ad6e9e4df1a/MauiApplication_ActivityLifecycleCallbacks')
	ptr @.tmr.795, ; 795 ('com/microsoft/maui/HybridJavaScriptInterface')
	ptr @.tmr.796, ; 796 ('com/microsoft/maui/ImageLoaderCallback')
	ptr @.tmr.797, ; 797 ('com/microsoft/maui/PlatformShadowDrawable')
	ptr @.tmr.798, ; 798 ('com/microsoft/maui/MauiViewGroup')
	ptr @.tmr.799, ; 799 ('com/microsoft/maui/PlatformAppCompatTextView')
	ptr @.tmr.800, ; 800 ('com/microsoft/maui/PlatformContentViewGroup')
	ptr @.tmr.801, ; 801 ('com/microsoft/maui/PlatformDispatcher')
	ptr @.tmr.802, ; 802 ('com/microsoft/maui/PlatformDrawable')
	ptr @.tmr.803, ; 803 ('com/microsoft/maui/PlatformDrawableStyle')
	ptr @.tmr.804, ; 804 ('com/microsoft/maui/PlatformFontSpan')
	ptr @.tmr.805, ; 805 ('com/microsoft/maui/PlatformInterop')
	ptr @.tmr.806, ; 806 ('com/microsoft/maui/PlatformLineHeightSpan')
	ptr @.tmr.807, ; 807 ('com/microsoft/maui/PlatformLogger')
	ptr @.tmr.808, ; 808 ('com/microsoft/maui/PlatformMauiAppCompatActivity')
	ptr @.tmr.809, ; 809 ('com/microsoft/maui/PlatformPaintType')
	ptr @.tmr.810, ; 810 ('com/microsoft/maui/PlatformViewGroup')
	ptr @.tmr.811, ; 811 ('com/microsoft/maui/PlatformWrapperView')
	ptr @.tmr.812, ; 812 ('crc6452ffdc5b34af3a0f/AccessibilityDelegateCompatWrapper')
	ptr @.tmr.813, ; 813 ('crc6452ffdc5b34af3a0f/BorderDrawable')
	ptr @.tmr.814, ; 814 ('crc6452ffdc5b34af3a0f/ContainerView')
	ptr @.tmr.815, ; 815 ('crc6452ffdc5b34af3a0f/ContentViewGroup')
	ptr @.tmr.816, ; 816 ('crc6452ffdc5b34af3a0f/FragmentManagerExtensions_CallBacks')
	ptr @.tmr.817, ; 817 ('crc6452ffdc5b34af3a0f/ImageGetter')
	ptr @.tmr.818, ; 818 ('crc6452ffdc5b34af3a0f/LayoutViewGroup')
	ptr @.tmr.819, ; 819 ('crc6452ffdc5b34af3a0f/LocalizedDigitsKeyListener')
	ptr @.tmr.820, ; 820 ('crc6452ffdc5b34af3a0f/MauiMaterialDatePicker')
	ptr @.tmr.821, ; 821 ('crc6452ffdc5b34af3a0f/MauiMaterialEditText')
	ptr @.tmr.822, ; 822 ('crc6452ffdc5b34af3a0f/MauiMaterialTextInputLayout')
	ptr @.tmr.823, ; 823 ('crc6452ffdc5b34af3a0f/MauiMaterialPicker')
	ptr @.tmr.824, ; 824 ('crc6452ffdc5b34af3a0f/MauiMaterialPickerBase')
	ptr @.tmr.825, ; 825 ('crc6452ffdc5b34af3a0f/MauiMaterialTextView')
	ptr @.tmr.826, ; 826 ('crc6452ffdc5b34af3a0f/MaterialActivityIndicator')
	ptr @.tmr.827, ; 827 ('crc6452ffdc5b34af3a0f/MauiAccessibilityDelegateCompat')
	ptr @.tmr.828, ; 828 ('crc6452ffdc5b34af3a0f/MauiAppCompatEditText')
	ptr @.tmr.829, ; 829 ('crc6452ffdc5b34af3a0f/MauiBoxView')
	ptr @.tmr.830, ; 830 ('crc6452ffdc5b34af3a0f/MauiDatePicker')
	ptr @.tmr.831, ; 831 ('crc6452ffdc5b34af3a0f/MauiHybridWebView')
	ptr @.tmr.832, ; 832 ('crc6452ffdc5b34af3a0f/MauiHybridWebViewClient')
	ptr @.tmr.833, ; 833 ('crc6452ffdc5b34af3a0f/MauiLayerDrawable')
	ptr @.tmr.834, ; 834 ('crc6452ffdc5b34af3a0f/MauiMaterialButton')
	ptr @.tmr.835, ; 835 ('crc6452ffdc5b34af3a0f/MauiMaterialButton_MauiResizableDrawable')
	ptr @.tmr.836, ; 836 ('crc6452ffdc5b34af3a0f/MauiMaterialContextThemeWrapper')
	ptr @.tmr.837, ; 837 ('crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputLayout')
	ptr @.tmr.838, ; 838 ('crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputEditText')
	ptr @.tmr.839, ; 839 ('crc6452ffdc5b34af3a0f/ClearButtonClickListener')
	ptr @.tmr.840, ; 840 ('crc6452ffdc5b34af3a0f/MauiMaterialTimePicker')
	ptr @.tmr.841, ; 841 ('crc6452ffdc5b34af3a0f/MauiPageControl')
	ptr @.tmr.842, ; 842 ('crc6452ffdc5b34af3a0f/MauiPageControl_TEditClickListener')
	ptr @.tmr.843, ; 843 ('crc6452ffdc5b34af3a0f/MauiPicker')
	ptr @.tmr.844, ; 844 ('crc6452ffdc5b34af3a0f/MauiPickerBase')
	ptr @.tmr.845, ; 845 ('crc6452ffdc5b34af3a0f/MauiScrollView')
	ptr @.tmr.846, ; 846 ('crc6452ffdc5b34af3a0f/MauiHorizontalScrollView')
	ptr @.tmr.847, ; 847 ('crc6452ffdc5b34af3a0f/MauiSearchView')
	ptr @.tmr.848, ; 848 ('crc6452ffdc5b34af3a0f/MauiShapeableImageView')
	ptr @.tmr.849, ; 849 ('crc6452ffdc5b34af3a0f/MaterialShapeableImageView')
	ptr @.tmr.850, ; 850 ('crc6452ffdc5b34af3a0f/MauiShapeView')
	ptr @.tmr.851, ; 851 ('crc6452ffdc5b34af3a0f/MauiStepper')
	ptr @.tmr.852, ; 852 ('crc6452ffdc5b34af3a0f/MauiSwipeRefreshLayout')
	ptr @.tmr.853, ; 853 ('crc6452ffdc5b34af3a0f/MauiSwipeView')
	ptr @.tmr.854, ; 854 ('crc6452ffdc5b34af3a0f/MauiTextView')
	ptr @.tmr.855, ; 855 ('crc6452ffdc5b34af3a0f/MauiTimePicker')
	ptr @.tmr.856, ; 856 ('crc6452ffdc5b34af3a0f/MauiWebChromeClient')
	ptr @.tmr.857, ; 857 ('crc6452ffdc5b34af3a0f/MauiWebView')
	ptr @.tmr.858, ; 858 ('crc6452ffdc5b34af3a0f/MauiWebViewClient')
	ptr @.tmr.859, ; 859 ('crc6452ffdc5b34af3a0f/MauiWindowInsetListener')
	ptr @.tmr.860, ; 860 ('microsoft/maui/platform/MauiNavHostFragment')
	ptr @.tmr.861, ; 861 ('crc6452ffdc5b34af3a0f/NavigationRootManager_ElementBasedFragment')
	ptr @.tmr.862, ; 862 ('crc6452ffdc5b34af3a0f/NavigationViewFragment')
	ptr @.tmr.863, ; 863 ('crc6452ffdc5b34af3a0f/ScopedFragment')
	ptr @.tmr.864, ; 864 ('crc6452ffdc5b34af3a0f/StackNavigationManager_Callbacks')
	ptr @.tmr.865, ; 865 ('crc6452ffdc5b34af3a0f/ViewFragment')
	ptr @.tmr.866, ; 866 ('crc6452ffdc5b34af3a0f/PlatformTouchGraphicsView')
	ptr @.tmr.867, ; 867 ('crc6452ffdc5b34af3a0f/StepperHandlerHolder')
	ptr @.tmr.868, ; 868 ('crc6452ffdc5b34af3a0f/StepperHandlerManager_StepperListener')
	ptr @.tmr.869, ; 869 ('crc6452ffdc5b34af3a0f/SwipeViewPager')
	ptr @.tmr.870, ; 870 ('crc6452ffdc5b34af3a0f/WebViewExtensions_JavascriptResult')
	ptr @.tmr.871, ; 871 ('crc6452ffdc5b34af3a0f/WrapperView')
	ptr @.tmr.872, ; 872 ('crc64fcf28c0e24b4cc31/ButtonHandler_ButtonClickListener')
	ptr @.tmr.873, ; 873 ('crc64fcf28c0e24b4cc31/ButtonHandler_ButtonTouchListener')
	ptr @.tmr.874, ; 874 ('crc64fcf28c0e24b4cc31/MaterialDatePickerPositiveButtonClickListener')
	ptr @.tmr.875, ; 875 ('crc64fcf28c0e24b4cc31/MaterialDatePickerDismissListener')
	ptr @.tmr.876, ; 876 ('crc64fcf28c0e24b4cc31/EntryHandler2_ClearButtonClickListener')
	ptr @.tmr.877, ; 877 ('crc64fcf28c0e24b4cc31/HybridWebViewHandler_HybridWebViewJavaScriptInterface')
	ptr @.tmr.878, ; 878 ('crc64fcf28c0e24b4cc31/SearchBarHandler_FocusChangeListener')
	ptr @.tmr.879, ; 879 ('crc64fcf28c0e24b4cc31/SliderHandler_SeekBarChangeListener')
	ptr @.tmr.880, ; 880 ('crc64fcf28c0e24b4cc31/SwitchHandler_CheckedChangeListener')
	ptr @.tmr.881, ; 881 ('crc64fcf28c0e24b4cc31/MaterialTimePickerPositiveButtonClickListener')
	ptr @.tmr.882, ; 882 ('crc64fcf28c0e24b4cc31/MaterialTimePickerDismissListener')
	ptr @.tmr.883, ; 883 ('crc64fcf28c0e24b4cc31/ToolbarHandler_ProcessBackClick')
	ptr @.tmr.884, ; 884 ('crc64b5e713d400f589b7/LinearGradientShaderFactory')
	ptr @.tmr.885, ; 885 ('crc64b5e713d400f589b7/RadialGradientShaderFactory')
	ptr @.tmr.886, ; 886 ('crc64b5e713d400f589b7/MauiDrawable')
	ptr @.tmr.887, ; 887 ('crc64a096dc44ad241142/PlatformTicker_DurationScaleListener')
	ptr @.tmr.888, ; 888 ('androidx/viewpager/widget/PagerAdapter')
	ptr @.tmr.889, ; 889 ('androidx/viewpager/widget/ViewPager')
	ptr @.tmr.890, ; 890 ('androidx/viewpager/widget/ViewPager$OnAdapterChangeListener')
	ptr @.tmr.891, ; 891 ('mono/androidx/viewpager/widget/ViewPager_OnAdapterChangeListenerImplementor')
	ptr @.tmr.892, ; 892 ('androidx/viewpager/widget/ViewPager$OnPageChangeListener')
	ptr @.tmr.893, ; 893 ('mono/androidx/viewpager/widget/ViewPager_OnPageChangeListenerImplementor')
	ptr @.tmr.894, ; 894 ('androidx/viewpager/widget/ViewPager$PageTransformer')
	ptr @.tmr.895, ; 895 ('androidx/coordinatorlayout/widget/CoordinatorLayout')
	ptr @.tmr.896, ; 896 ('androidx/coordinatorlayout/widget/CoordinatorLayout$Behavior')
	ptr @.tmr.897, ; 897 ('androidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams')
	ptr @.tmr.898, ; 898 ('com/google/android/material/timepicker/MaterialTimePicker')
	ptr @.tmr.899, ; 899 ('com/google/android/material/timepicker/MaterialTimePicker$Builder')
	ptr @.tmr.900, ; 900 ('com/google/android/material/textview/MaterialTextView')
	ptr @.tmr.901, ; 901 ('com/google/android/material/slider/LabelFormatter')
	ptr @.tmr.902, ; 902 ('com/google/android/material/slider/Slider')
	ptr @.tmr.903, ; 903 ('com/google/android/material/shape/CornerTreatment')
	ptr @.tmr.904, ; 904 ('com/google/android/material/shape/EdgeTreatment')
	ptr @.tmr.905, ; 905 ('com/google/android/material/shape/CornerSize')
	ptr @.tmr.906, ; 906 ('com/google/android/material/shape/MaterialShapeDrawable')
	ptr @.tmr.907, ; 907 ('com/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState')
	ptr @.tmr.908, ; 908 ('com/google/android/material/shape/ShapeAppearanceModel')
	ptr @.tmr.909, ; 909 ('com/google/android/material/shape/ShapeAppearanceModel$Builder')
	ptr @.tmr.910, ; 910 ('com/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator')
	ptr @.tmr.911, ; 911 ('com/google/android/material/shape/ShapePath')
	ptr @.tmr.912, ; 912 ('com/google/android/material/shape/ShapePathModel')
	ptr @.tmr.913, ; 913 ('com/google/android/material/radiobutton/MaterialRadioButton')
	ptr @.tmr.914, ; 914 ('com/google/android/material/progressindicator/AnimatorDurationScaleProvider')
	ptr @.tmr.915, ; 915 ('com/google/android/material/progressindicator/BaseProgressIndicator')
	ptr @.tmr.916, ; 916 ('com/google/android/material/progressindicator/CircularProgressIndicator')
	ptr @.tmr.917, ; 917 ('com/google/android/material/progressindicator/LinearProgressIndicator')
	ptr @.tmr.918, ; 918 ('com/google/android/material/materialswitch/MaterialSwitch')
	ptr @.tmr.919, ; 919 ('com/google/android/material/imageview/ShapeableImageView')
	ptr @.tmr.920, ; 920 ('com/google/android/material/elevation/ElevationOverlayProvider')
	ptr @.tmr.921, ; 921 ('com/google/android/material/dialog/MaterialAlertDialogBuilder')
	ptr @.tmr.922, ; 922 ('com/google/android/material/datepicker/CalendarConstraints')
	ptr @.tmr.923, ; 923 ('com/google/android/material/datepicker/CalendarConstraints$Builder')
	ptr @.tmr.924, ; 924 ('com/google/android/material/datepicker/CalendarConstraints$DateValidator')
	ptr @.tmr.925, ; 925 ('com/google/android/material/datepicker/CompositeDateValidator')
	ptr @.tmr.926, ; 926 ('com/google/android/material/datepicker/DateValidatorPointBackward')
	ptr @.tmr.927, ; 927 ('com/google/android/material/datepicker/DateValidatorPointForward')
	ptr @.tmr.928, ; 928 ('com/google/android/material/datepicker/DayViewDecorator')
	ptr @.tmr.929, ; 929 ('com/google/android/material/datepicker/DateSelector')
	ptr @.tmr.930, ; 930 ('com/google/android/material/datepicker/MaterialPickerOnPositiveButtonClickListener')
	ptr @.tmr.931, ; 931 ('com/google/android/material/datepicker/MaterialDatePicker')
	ptr @.tmr.932, ; 932 ('com/google/android/material/datepicker/MaterialDatePicker$Builder')
	ptr @.tmr.933, ; 933 ('com/google/android/material/datepicker/OnSelectionChangedListener')
	ptr @.tmr.934, ; 934 ('com/google/android/material/checkbox/MaterialCheckBox')
	ptr @.tmr.935, ; 935 ('com/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener')
	ptr @.tmr.936, ; 936 ('mono/com/google/android/material/checkbox/MaterialCheckBox_OnCheckedStateChangedListenerImplementor')
	ptr @.tmr.937, ; 937 ('com/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener')
	ptr @.tmr.938, ; 938 ('mono/com/google/android/material/checkbox/MaterialCheckBox_OnErrorChangedListenerImplementor')
	ptr @.tmr.939, ; 939 ('com/google/android/material/button/MaterialButton')
	ptr @.tmr.940, ; 940 ('com/google/android/material/button/MaterialButton$OnCheckedChangeListener')
	ptr @.tmr.941, ; 941 ('mono/com/google/android/material/button/MaterialButton_OnCheckedChangeListenerImplementor')
	ptr @.tmr.942, ; 942 ('com/google/android/material/bottomsheet/BottomSheetBehavior')
	ptr @.tmr.943, ; 943 ('com/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback')
	ptr @.tmr.944, ; 944 ('com/google/android/material/bottomsheet/BottomSheetDialog')
	ptr @.tmr.945, ; 945 ('com/google/android/material/badge/BadgeDrawable')
	ptr @.tmr.946, ; 946 ('com/google/android/material/navigation/NavigationBarView')
	ptr @.tmr.947, ; 947 ('com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener')
	ptr @.tmr.948, ; 948 ('mono/com/google/android/material/navigation/NavigationBarView_OnItemReselectedListenerImplementor')
	ptr @.tmr.949, ; 949 ('com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener')
	ptr @.tmr.950, ; 950 ('mono/com/google/android/material/navigation/NavigationBarView_OnItemSelectedListenerImplementor')
	ptr @.tmr.951, ; 951 ('com/google/android/material/navigation/NavigationBarItemView')
	ptr @.tmr.952, ; 952 ('com/google/android/material/navigation/NavigationBarMenuView')
	ptr @.tmr.953, ; 953 ('com/google/android/material/navigation/NavigationBarPresenter')
	ptr @.tmr.954, ; 954 ('com/google/android/material/navigation/NavigationView')
	ptr @.tmr.955, ; 955 ('com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener')
	ptr @.tmr.956, ; 956 ('mono/com/google/android/material/navigation/NavigationView_OnNavigationItemSelectedListenerImplementor')
	ptr @.tmr.957, ; 957 ('com/google/android/material/textfield/TextInputLayout')
	ptr @.tmr.958, ; 958 ('com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate')
	ptr @.tmr.959, ; 959 ('com/google/android/material/textfield/TextInputLayout$LengthCounter')
	ptr @.tmr.960, ; 960 ('com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener')
	ptr @.tmr.961, ; 961 ('mono/com/google/android/material/textfield/TextInputLayout_OnEditTextAttachedListenerImplementor')
	ptr @.tmr.962, ; 962 ('com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener')
	ptr @.tmr.963, ; 963 ('mono/com/google/android/material/textfield/TextInputLayout_OnEndIconChangedListenerImplementor')
	ptr @.tmr.964, ; 964 ('com/google/android/material/textfield/TextInputEditText')
	ptr @.tmr.965, ; 965 ('com/google/android/material/tabs/TabLayout')
	ptr @.tmr.966, ; 966 ('com/google/android/material/tabs/TabLayout$TabView')
	ptr @.tmr.967, ; 967 ('com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener')
	ptr @.tmr.968, ; 968 ('mono/com/google/android/material/tabs/TabLayout_BaseOnTabSelectedListenerImplementor')
	ptr @.tmr.969, ; 969 ('com/google/android/material/tabs/TabLayout$OnTabSelectedListener')
	ptr @.tmr.970, ; 970 ('com/google/android/material/tabs/TabLayout$Tab')
	ptr @.tmr.971, ; 971 ('com/google/android/material/tabs/TabLayoutMediator')
	ptr @.tmr.972, ; 972 ('com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy')
	ptr @.tmr.973, ; 973 ('com/google/android/material/internal/StaticLayoutBuilderConfigurer')
	ptr @.tmr.974, ; 974 ('com/google/android/material/internal/ScrimInsetsFrameLayout')
	ptr @.tmr.975, ; 975 ('com/google/android/material/bottomnavigation/BottomNavigationItemView')
	ptr @.tmr.976, ; 976 ('com/google/android/material/bottomnavigation/BottomNavigationMenuView')
	ptr @.tmr.977, ; 977 ('com/google/android/material/bottomnavigation/BottomNavigationView')
	ptr @.tmr.978, ; 978 ('com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener')
	ptr @.tmr.979, ; 979 ('com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener')
	ptr @.tmr.980, ; 980 ('com/google/android/material/appbar/CollapsingToolbarLayout')
	ptr @.tmr.981, ; 981 ('com/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer')
	ptr @.tmr.982, ; 982 ('com/google/android/material/appbar/AppBarLayout')
	ptr @.tmr.983, ; 983 ('com/google/android/material/appbar/AppBarLayout$BaseBehavior')
	ptr @.tmr.984, ; 984 ('com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback')
	ptr @.tmr.985, ; 985 ('com/google/android/material/appbar/AppBarLayout$Behavior')
	ptr @.tmr.986, ; 986 ('com/google/android/material/appbar/AppBarLayout$ChildScrollEffect')
	ptr @.tmr.987, ; 987 ('com/google/android/material/appbar/AppBarLayout$LayoutParams')
	ptr @.tmr.988, ; 988 ('com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener')
	ptr @.tmr.989, ; 989 ('mono/com/google/android/material/appbar/AppBarLayout_LiftOnScrollListenerImplementor')
	ptr @.tmr.990, ; 990 ('com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener')
	ptr @.tmr.991, ; 991 ('mono/com/google/android/material/appbar/AppBarLayout_OnOffsetChangedListenerImplementor')
	ptr @.tmr.992, ; 992 ('com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior')
	ptr @.tmr.993, ; 993 ('com/google/android/material/appbar/HeaderBehavior')
	ptr @.tmr.994, ; 994 ('com/google/android/material/appbar/HeaderScrollingViewBehavior')
	ptr @.tmr.995, ; 995 ('com/google/android/material/appbar/MaterialToolbar')
	ptr @.tmr.996, ; 996 ('com/google/android/material/appbar/ViewOffsetBehavior')
	ptr @.tmr.997, ; 997 ('crc6405d3442bc172c5a3/NaluShellItemRenderer')
	ptr @.tmr.998, ; 998 ('crc6405d3442bc172c5a3/NaluShellItemRendererNavigationBlurSupportLayout')
	ptr @.tmr.999, ; 999 ('crc6405d3442bc172c5a3/NaluShellItemRendererNavigationLayout')
	ptr @.tmr.1000, ; 1000 ('crc6405d3442bc172c5a3/NaluShellItemRendererOuterLayout')
	ptr @.tmr.1001, ; 1001 ('crc6405d3442bc172c5a3/NaluShellItemRendererTabBarLayout')
	ptr @.tmr.1002, ; 1002 ('crc64d03425a244440d8e/AnimatorIsRunningListener')
	ptr @.tmr.1003, ; 1003 ('crc64d03425a244440d8e/EmptyVirtualScrollRecyclerViewAdapter')
	ptr @.tmr.1004, ; 1004 ('crc64d03425a244440d8e/VirtualScrollHandler_SwipeRefreshListener')
	ptr @.tmr.1005, ; 1005 ('crc64d03425a244440d8e/VirtualScrollRecyclerView')
	ptr @.tmr.1006, ; 1006 ('crc64d03425a244440d8e/VirtualScrollRecyclerViewAdapter')
	ptr @.tmr.1007, ; 1007 ('crc64d03425a244440d8e/VirtualScrollRecyclerViewLinearSmoothScroller')
	ptr @.tmr.1008, ; 1008 ('crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollHelper')
	ptr @.tmr.1009, ; 1009 ('crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollListener')
	ptr @.tmr.1010, ; 1010 ('crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollStateListener')
	ptr @.tmr.1011, ; 1011 ('crc64d03425a244440d8e/VirtualScrollTouchHelperCallback')
	ptr @.tmr.1012, ; 1012 ('crc64d03425a244440d8e/VirtualScrollViewHolder')
	ptr @.tmr.1013, ; 1013 ('crc64d03425a244440d8e/VirtualScrollViewWrapper')
	ptr @.tmr.1014, ; 1014 ('androidx/lifecycle/Lifecycle')
	ptr @.tmr.1015, ; 1015 ('androidx/lifecycle/Lifecycle$Event')
	ptr @.tmr.1016, ; 1016 ('androidx/lifecycle/Lifecycle$State')
	ptr @.tmr.1017, ; 1017 ('androidx/lifecycle/AtomicReference')
	ptr @.tmr.1018, ; 1018 ('androidx/lifecycle/LifecycleObserver')
	ptr @.tmr.1019, ; 1019 ('androidx/lifecycle/LifecycleOwner')
	ptr @.tmr.1020, ; 1020 ('kotlinx/coroutines/CoroutineScope')
	ptr @.tmr.1021, ; 1021 ('kotlinx/coroutines/flow/Flow')
	ptr @.tmr.1022, ; 1022 ('kotlinx/coroutines/flow/FlowCollector')
	ptr @.tmr.1023, ; 1023 ('kotlinx/coroutines/flow/MutableSharedFlow')
	ptr @.tmr.1024, ; 1024 ('kotlinx/coroutines/flow/MutableStateFlow')
	ptr @.tmr.1025, ; 1025 ('kotlinx/coroutines/flow/SharedFlow')
	ptr @.tmr.1026, ; 1026 ('kotlinx/coroutines/flow/StateFlow')
	ptr @.tmr.1027, ; 1027 ('kotlinx/serialization/DeserializationStrategy')
	ptr @.tmr.1028, ; 1028 ('kotlinx/serialization/KSerializer')
	ptr @.tmr.1029, ; 1029 ('kotlinx/serialization/SerializationStrategy')
	ptr @.tmr.1030, ; 1030 ('kotlinx/serialization/encoding/CompositeDecoder$Companion')
	ptr @.tmr.1031, ; 1031 ('kotlinx/serialization/encoding/CompositeDecoder')
	ptr @.tmr.1032, ; 1032 ('kotlinx/serialization/encoding/CompositeEncoder')
	ptr @.tmr.1033, ; 1033 ('kotlinx/serialization/encoding/Decoder')
	ptr @.tmr.1034, ; 1034 ('kotlinx/serialization/encoding/Encoder')
	ptr @.tmr.1035, ; 1035 ('kotlinx/serialization/descriptors/SerialDescriptor')
	ptr @.tmr.1036, ; 1036 ('kotlinx/serialization/descriptors/SerialKind')
	ptr @.tmr.1037, ; 1037 ('[Ljava/lang/Object;')
	ptr @.tmr.1038, ; 1038 ('[Z')
	ptr @.tmr.1039, ; 1039 ('[B')
	ptr @.tmr.1040, ; 1040 ('[C')
	ptr @.tmr.1041, ; 1041 ('[S')
	ptr @.tmr.1042, ; 1042 ('[I')
	ptr @.tmr.1043, ; 1043 ('[J')
	ptr @.tmr.1044, ; 1044 ('[F')
	ptr @.tmr.1045, ; 1045 ('[D')
	ptr @.tmr.1046, ; 1046 ('net/dot/jni/internal/JavaProxyObject')
	ptr @.tmr.1047, ; 1047 ('net/dot/jni/internal/JavaProxyThrowable')
	ptr @.tmr.1048, ; 1048 ('net/dot/jni/ManagedPeer')
	ptr @.tmr.1049, ; 1049 ('androidx/lifecycle/SavedStateHandle')
	ptr @.tmr.1050, ; 1050 ('androidx/recyclerview/widget/GridLayoutManager')
	ptr @.tmr.1051, ; 1051 ('androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup')
	ptr @.tmr.1052, ; 1052 ('androidx/recyclerview/widget/ItemTouchUIUtil')
	ptr @.tmr.1053, ; 1053 ('androidx/recyclerview/widget/ItemTouchHelper')
	ptr @.tmr.1054, ; 1054 ('androidx/recyclerview/widget/ItemTouchHelper$Callback')
	ptr @.tmr.1055, ; 1055 ('androidx/recyclerview/widget/LinearLayoutManager')
	ptr @.tmr.1056, ; 1056 ('androidx/recyclerview/widget/LinearSmoothScroller')
	ptr @.tmr.1057, ; 1057 ('androidx/recyclerview/widget/LinearSnapHelper')
	ptr @.tmr.1058, ; 1058 ('androidx/recyclerview/widget/OrientationHelper')
	ptr @.tmr.1059, ; 1059 ('androidx/recyclerview/widget/PagerSnapHelper')
	ptr @.tmr.1060, ; 1060 ('androidx/recyclerview/widget/RecyclerView')
	ptr @.tmr.1061, ; 1061 ('androidx/recyclerview/widget/RecyclerView$Adapter')
	ptr @.tmr.1062, ; 1062 ('androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy')
	ptr @.tmr.1063, ; 1063 ('androidx/recyclerview/widget/RecyclerView$AdapterDataObserver')
	ptr @.tmr.1064, ; 1064 ('androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback')
	ptr @.tmr.1065, ; 1065 ('androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory')
	ptr @.tmr.1066, ; 1066 ('androidx/recyclerview/widget/RecyclerView$ItemAnimator')
	ptr @.tmr.1067, ; 1067 ('androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener')
	ptr @.tmr.1068, ; 1068 ('androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo')
	ptr @.tmr.1069, ; 1069 ('androidx/recyclerview/widget/RecyclerView$ItemDecoration')
	ptr @.tmr.1070, ; 1070 ('androidx/recyclerview/widget/RecyclerView$LayoutManager')
	ptr @.tmr.1071, ; 1071 ('androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry')
	ptr @.tmr.1072, ; 1072 ('androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties')
	ptr @.tmr.1073, ; 1073 ('androidx/recyclerview/widget/RecyclerView$LayoutParams')
	ptr @.tmr.1074, ; 1074 ('androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener')
	ptr @.tmr.1075, ; 1075 ('mono/androidx/recyclerview/widget/RecyclerView_OnChildAttachStateChangeListenerImplementor')
	ptr @.tmr.1076, ; 1076 ('androidx/recyclerview/widget/RecyclerView$OnFlingListener')
	ptr @.tmr.1077, ; 1077 ('androidx/recyclerview/widget/RecyclerView$OnItemTouchListener')
	ptr @.tmr.1078, ; 1078 ('mono/androidx/recyclerview/widget/RecyclerView_OnItemTouchListenerImplementor')
	ptr @.tmr.1079, ; 1079 ('androidx/recyclerview/widget/RecyclerView$OnScrollListener')
	ptr @.tmr.1080, ; 1080 ('androidx/recyclerview/widget/RecyclerView$RecycledViewPool')
	ptr @.tmr.1081, ; 1081 ('androidx/recyclerview/widget/RecyclerView$Recycler')
	ptr @.tmr.1082, ; 1082 ('androidx/recyclerview/widget/RecyclerView$RecyclerListener')
	ptr @.tmr.1083, ; 1083 ('mono/androidx/recyclerview/widget/RecyclerView_RecyclerListenerImplementor')
	ptr @.tmr.1084, ; 1084 ('androidx/recyclerview/widget/RecyclerView$SmoothScroller')
	ptr @.tmr.1085, ; 1085 ('androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action')
	ptr @.tmr.1086, ; 1086 ('androidx/recyclerview/widget/RecyclerView$State')
	ptr @.tmr.1087, ; 1087 ('androidx/recyclerview/widget/RecyclerView$ViewCacheExtension')
	ptr @.tmr.1088, ; 1088 ('androidx/recyclerview/widget/RecyclerView$ViewHolder')
	ptr @.tmr.1089, ; 1089 ('androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate')
	ptr @.tmr.1090, ; 1090 ('androidx/recyclerview/widget/SnapHelper')
	ptr @.tmr.1091, ; 1091 ('androidx/fragment/app/FragmentActivity')
	ptr @.tmr.1092, ; 1092 ('androidx/fragment/app/DialogFragment')
	ptr @.tmr.1093, ; 1093 ('androidx/fragment/app/Fragment')
	ptr @.tmr.1094, ; 1094 ('androidx/fragment/app/Fragment$SavedState')
	ptr @.tmr.1095, ; 1095 ('androidx/fragment/app/FragmentContainer')
	ptr @.tmr.1096, ; 1096 ('androidx/fragment/app/FragmentContainerView')
	ptr @.tmr.1097, ; 1097 ('androidx/fragment/app/FragmentFactory')
	ptr @.tmr.1098, ; 1098 ('androidx/fragment/app/FragmentHostCallback')
	ptr @.tmr.1099, ; 1099 ('androidx/fragment/app/FragmentManager')
	ptr @.tmr.1100, ; 1100 ('androidx/fragment/app/FragmentManager$BackStackEntry')
	ptr @.tmr.1101, ; 1101 ('androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks')
	ptr @.tmr.1102, ; 1102 ('androidx/fragment/app/FragmentManager$OnBackStackChangedListener')
	ptr @.tmr.1103, ; 1103 ('mono/androidx/fragment/app/FragmentManager_OnBackStackChangedListenerImplementor')
	ptr @.tmr.1104, ; 1104 ('androidx/fragment/app/FragmentTransaction')
	ptr @.tmr.1105, ; 1105 ('androidx/fragment/app/FragmentOnAttachListener')
	ptr @.tmr.1106, ; 1106 ('mono/androidx/fragment/app/FragmentOnAttachListenerImplementor')
	ptr @.tmr.1107, ; 1107 ('androidx/fragment/app/FragmentResultListener')
	ptr @.tmr.1108, ; 1108 ('androidx/fragment/app/strictmode/FragmentStrictMode')
	ptr @.tmr.1109, ; 1109 ('androidx/fragment/app/strictmode/FragmentStrictMode$Policy')
	ptr @.tmr.1110, ; 1110 ('androidx/fragment/app/strictmode/Violation')
	ptr @.tmr.1111, ; 1111 ('androidx/collection/SparseArrayCompat')
	ptr @.tmr.1112, ; 1112 ('crc646c15a5cc8491a09d/ClippableContentViewGroup')
	ptr @.tmr.1113, ; 1113 ('crc64f728827fec74e9c3/TapWindowTracker_GestureListener')
	ptr @.tmr.1114, ; 1114 ('crc64f728827fec74e9c3/Toolbar_Container')
	ptr @.tmr.1115, ; 1115 ('crc64338477404e88479c/ColorChangeRevealDrawable')
	ptr @.tmr.1116, ; 1116 ('crc64338477404e88479c/ControlsAccessibilityDelegate')
	ptr @.tmr.1117, ; 1117 ('crc64338477404e88479c/DragAndDropGestureHandler')
	ptr @.tmr.1118, ; 1118 ('crc64338477404e88479c/DragAndDropGestureHandler_CustomLocalStateData')
	ptr @.tmr.1119, ; 1119 ('crc64338477404e88479c/ToolbarExtensions_ToolbarTitleIconImageView')
	ptr @.tmr.1120, ; 1120 ('crc64338477404e88479c/ToolbarExtensions_AccessibilityDelegateCompatImpl')
	ptr @.tmr.1121, ; 1121 ('crc64338477404e88479c/FragmentContainer')
	ptr @.tmr.1122, ; 1122 ('crc64338477404e88479c/GenericAnimatorListener')
	ptr @.tmr.1123, ; 1123 ('crc64338477404e88479c/GenericGlobalLayoutListener')
	ptr @.tmr.1124, ; 1124 ('crc64338477404e88479c/GenericMenuClickListener')
	ptr @.tmr.1125, ; 1125 ('crc64338477404e88479c/GradientStrokeDrawable')
	ptr @.tmr.1126, ; 1126 ('crc64338477404e88479c/InnerGestureListener')
	ptr @.tmr.1127, ; 1127 ('crc64338477404e88479c/InnerScaleListener')
	ptr @.tmr.1128, ; 1128 ('crc64338477404e88479c/MauiViewPager')
	ptr @.tmr.1129, ; 1129 ('crc64338477404e88479c/MultiPageFragmentStateAdapter_1')
	ptr @.tmr.1130, ; 1130 ('crc64338477404e88479c/PointerGestureHandler')
	ptr @.tmr.1131, ; 1131 ('crc64338477404e88479c/TapAndPanGestureDetector')
	ptr @.tmr.1132, ; 1132 ('crc64338477404e88479c/ModalNavigationManager_ModalFragment')
	ptr @.tmr.1133, ; 1133 ('crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog')
	ptr @.tmr.1134, ; 1134 ('crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog_CallBack')
	ptr @.tmr.1135, ; 1135 ('crc640ec207abc449b2ca/ContainerView')
	ptr @.tmr.1136, ; 1136 ('crc640ec207abc449b2ca/CustomFrameLayout')
	ptr @.tmr.1137, ; 1137 ('crc640ec207abc449b2ca/ShellContentFragment')
	ptr @.tmr.1138, ; 1138 ('crc640ec207abc449b2ca/ShellFlyoutLayout')
	ptr @.tmr.1139, ; 1139 ('crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter')
	ptr @.tmr.1140, ; 1140 ('crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ShellLinearLayout')
	ptr @.tmr.1141, ; 1141 ('crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ElementViewHolder')
	ptr @.tmr.1142, ; 1142 ('crc640ec207abc449b2ca/ShellFlyoutRenderer')
	ptr @.tmr.1143, ; 1143 ('crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer')
	ptr @.tmr.1144, ; 1144 ('crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_ShellFlyoutWindowInsetListener')
	ptr @.tmr.1145, ; 1145 ('crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_HeaderContainer')
	ptr @.tmr.1146, ; 1146 ('crc640ec207abc449b2ca/RecyclerViewContainer')
	ptr @.tmr.1147, ; 1147 ('crc640ec207abc449b2ca/ScrollLayoutManager')
	ptr @.tmr.1148, ; 1148 ('crc640ec207abc449b2ca/ShellFragmentContainer')
	ptr @.tmr.1149, ; 1149 ('crc640ec207abc449b2ca/ShellFragmentStateAdapter')
	ptr @.tmr.1150, ; 1150 ('crc640ec207abc449b2ca/ShellItemRenderer')
	ptr @.tmr.1151, ; 1151 ('crc640ec207abc449b2ca/ShellItemRendererBase')
	ptr @.tmr.1152, ; 1152 ('crc640ec207abc449b2ca/ShellPageContainer')
	ptr @.tmr.1153, ; 1153 ('crc640ec207abc449b2ca/ShellSearchView')
	ptr @.tmr.1154, ; 1154 ('crc640ec207abc449b2ca/ShellSearchView_ClipDrawableWrapper')
	ptr @.tmr.1155, ; 1155 ('crc640ec207abc449b2ca/ShellSearchViewAdapter')
	ptr @.tmr.1156, ; 1156 ('crc640ec207abc449b2ca/ShellSearchViewAdapter_CustomFilter')
	ptr @.tmr.1157, ; 1157 ('crc640ec207abc449b2ca/ShellSearchViewAdapter_ObjectWrapper')
	ptr @.tmr.1158, ; 1158 ('crc640ec207abc449b2ca/ShellSectionRenderer')
	ptr @.tmr.1159, ; 1159 ('crc640ec207abc449b2ca/ShellSectionRenderer_ViewPagerPageChanged')
	ptr @.tmr.1160, ; 1160 ('crc640ec207abc449b2ca/ShellToolbarTracker')
	ptr @.tmr.1161, ; 1161 ('crc640ec207abc449b2ca/ShellToolbarTracker_FlyoutIconDrawerDrawable')
	ptr @.tmr.1162, ; 1162 ('crc649ff77a65592e7d55/TabbedPageManager_TempView')
	ptr @.tmr.1163, ; 1163 ('crc649ff77a65592e7d55/TabbedPageManager_Listeners')
	ptr @.tmr.1164, ; 1164 ('crc645d80431ce5f73f11/CarouselViewAdapter_2')
	ptr @.tmr.1165, ; 1165 ('crc645d80431ce5f73f11/EmptyViewAdapter')
	ptr @.tmr.1166, ; 1166 ('crc645d80431ce5f73f11/GroupableItemsViewAdapter_2')
	ptr @.tmr.1167, ; 1167 ('crc645d80431ce5f73f11/ItemsViewAdapter_2')
	ptr @.tmr.1168, ; 1168 ('crc645d80431ce5f73f11/ReorderableItemsViewAdapter_2')
	ptr @.tmr.1169, ; 1169 ('crc645d80431ce5f73f11/SelectableItemsViewAdapter_2')
	ptr @.tmr.1170, ; 1170 ('crc645d80431ce5f73f11/StructuredItemsViewAdapter_2')
	ptr @.tmr.1171, ; 1171 ('crc645d80431ce5f73f11/CarouselSpacingItemDecoration')
	ptr @.tmr.1172, ; 1172 ('crc645d80431ce5f73f11/CarouselViewOnScrollListener')
	ptr @.tmr.1173, ; 1173 ('crc645d80431ce5f73f11/DataChangeObserver')
	ptr @.tmr.1174, ; 1174 ('crc645d80431ce5f73f11/GridLayoutSpanSizeLookup')
	ptr @.tmr.1175, ; 1175 ('crc645d80431ce5f73f11/ItemContentView')
	ptr @.tmr.1176, ; 1176 ('crc645d80431ce5f73f11/MauiCarouselRecyclerView')
	ptr @.tmr.1177, ; 1177 ('crc645d80431ce5f73f11/MauiCarouselRecyclerView_CarouselViewOnGlobalLayoutListener')
	ptr @.tmr.1178, ; 1178 ('crc645d80431ce5f73f11/MauiRecyclerView_3')
	ptr @.tmr.1179, ; 1179 ('crc645d80431ce5f73f11/PositionalSmoothScroller')
	ptr @.tmr.1180, ; 1180 ('crc645d80431ce5f73f11/RecyclerViewScrollListener_2')
	ptr @.tmr.1181, ; 1181 ('crc645d80431ce5f73f11/ScrollHelper')
	ptr @.tmr.1182, ; 1182 ('crc645d80431ce5f73f11/SelectableViewHolder')
	ptr @.tmr.1183, ; 1183 ('crc645d80431ce5f73f11/SimpleItemTouchHelperCallback')
	ptr @.tmr.1184, ; 1184 ('crc645d80431ce5f73f11/SimpleViewHolder')
	ptr @.tmr.1185, ; 1185 ('crc645d80431ce5f73f11/SizedItemContentView')
	ptr @.tmr.1186, ; 1186 ('crc645d80431ce5f73f11/CenterSnapHelper')
	ptr @.tmr.1187, ; 1187 ('crc645d80431ce5f73f11/EdgeSnapHelper')
	ptr @.tmr.1188, ; 1188 ('crc645d80431ce5f73f11/EndSingleSnapHelper')
	ptr @.tmr.1189, ; 1189 ('crc645d80431ce5f73f11/EndSnapHelper')
	ptr @.tmr.1190, ; 1190 ('crc645d80431ce5f73f11/NongreedySnapHelper')
	ptr @.tmr.1191, ; 1191 ('crc645d80431ce5f73f11/NongreedySnapHelper_InitialScrollListener')
	ptr @.tmr.1192, ; 1192 ('crc645d80431ce5f73f11/SingleSnapHelper')
	ptr @.tmr.1193, ; 1193 ('crc645d80431ce5f73f11/StartSingleSnapHelper')
	ptr @.tmr.1194, ; 1194 ('crc645d80431ce5f73f11/StartSnapHelper')
	ptr @.tmr.1195, ; 1195 ('crc645d80431ce5f73f11/SpacingItemDecoration')
	ptr @.tmr.1196, ; 1196 ('crc645d80431ce5f73f11/TemplatedItemViewHolder')
	ptr @.tmr.1197, ; 1197 ('crc645d80431ce5f73f11/TextViewHolder')
	ptr @.tmr.1198, ; 1198 ('crc64e1fb321c08285b90/FrameRenderer')
	ptr @.tmr.1199, ; 1199 ('crc64e1fb321c08285b90/ViewRenderer')
	ptr @.tmr.1200, ; 1200 ('crc64e1fb321c08285b90/ViewRenderer_2')
	ptr @.tmr.1201, ; 1201 ('crc64e1fb321c08285b90/VisualElementRenderer_1')
	ptr @.tmr.1202, ; 1202 ('crc64e1fb321c08285b90/BaseCellView')
	ptr @.tmr.1203, ; 1203 ('crc64e1fb321c08285b90/CellAdapter')
	ptr @.tmr.1204, ; 1204 ('crc64e1fb321c08285b90/CellRenderer_RendererHolder')
	ptr @.tmr.1205, ; 1205 ('crc64e1fb321c08285b90/ConditionalFocusLayout')
	ptr @.tmr.1206, ; 1206 ('crc64e1fb321c08285b90/EntryCellEditText')
	ptr @.tmr.1207, ; 1207 ('crc64e1fb321c08285b90/EntryCellView')
	ptr @.tmr.1208, ; 1208 ('crc64e1fb321c08285b90/GroupedListViewAdapter')
	ptr @.tmr.1209, ; 1209 ('crc64e1fb321c08285b90/ListViewAdapter')
	ptr @.tmr.1210, ; 1210 ('crc64e1fb321c08285b90/ListViewRenderer')
	ptr @.tmr.1211, ; 1211 ('crc64e1fb321c08285b90/ListViewRenderer_Container')
	ptr @.tmr.1212, ; 1212 ('crc64e1fb321c08285b90/ListViewRenderer_SwipeRefreshLayoutWithFixedNestedScrolling')
	ptr @.tmr.1213, ; 1213 ('crc64e1fb321c08285b90/ListViewRenderer_ListViewSwipeRefreshLayoutListener')
	ptr @.tmr.1214, ; 1214 ('crc64e1fb321c08285b90/ListViewRenderer_ListViewScrollDetector')
	ptr @.tmr.1215, ; 1215 ('crc64e1fb321c08285b90/SwitchCellView')
	ptr @.tmr.1216, ; 1216 ('crc64e1fb321c08285b90/TextCellRenderer_TextCellView')
	ptr @.tmr.1217, ; 1217 ('crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer')
	ptr @.tmr.1218, ; 1218 ('crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_TapGestureListener')
	ptr @.tmr.1219, ; 1219 ('crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_LongPressGestureListener')
	ptr @.tmr.1220, ; 1220 ('crc64e1fb321c08285b90/TableViewModelRenderer')
	ptr @.tmr.1221, ; 1221 ('crc64e1fb321c08285b90/TableViewRenderer')
	ptr @.tmr.1222, ; 1222 ('androidx/savedstate/SavedStateRegistry')
	ptr @.tmr.1223, ; 1223 ('androidx/savedstate/SavedStateRegistry$SavedStateProvider')
	ptr @.tmr.1224, ; 1224 ('androidx/appcompat/content/res/AppCompatResources')
	ptr @.tmr.1225, ; 1225 ('androidx/appcompat/graphics/drawable/DrawableWrapperCompat')
	ptr @.tmr.1226, ; 1226 ('kotlin/Function')
	ptr @.tmr.1227, ; 1227 ('kotlin/sequences/Sequence')
	ptr @.tmr.1228, ; 1228 ('kotlin/reflect/KAnnotatedElement')
	ptr @.tmr.1229, ; 1229 ('kotlin/reflect/KCallable')
	ptr @.tmr.1230, ; 1230 ('kotlin/reflect/KClass')
	ptr @.tmr.1231, ; 1231 ('kotlin/reflect/KClassifier')
	ptr @.tmr.1232, ; 1232 ('kotlin/reflect/KDeclarationContainer')
	ptr @.tmr.1233, ; 1233 ('kotlin/reflect/KFunction')
	ptr @.tmr.1234, ; 1234 ('kotlin/reflect/KParameter$Kind')
	ptr @.tmr.1235, ; 1235 ('kotlin/reflect/KParameter')
	ptr @.tmr.1236, ; 1236 ('kotlin/reflect/KType')
	ptr @.tmr.1237, ; 1237 ('kotlin/reflect/KTypeParameter')
	ptr @.tmr.1238, ; 1238 ('kotlin/reflect/KTypeProjection')
	ptr @.tmr.1239, ; 1239 ('kotlin/reflect/KTypeProjection$Companion')
	ptr @.tmr.1240, ; 1240 ('kotlin/reflect/KVariance')
	ptr @.tmr.1241, ; 1241 ('kotlin/reflect/KVisibility')
	ptr @.tmr.1242, ; 1242 ('kotlin/jvm/internal/markers/KMappedMarker')
	ptr @.tmr.1243, ; 1243 ('kotlin/jvm/functions/Function0')
	ptr @.tmr.1244, ; 1244 ('kotlin/jvm/functions/Function1')
	ptr @.tmr.1245, ; 1245 ('kotlin/jvm/functions/Function2')
	ptr @.tmr.1246, ; 1246 ('kotlin/enums/EnumEntries')
	ptr @.tmr.1247, ; 1247 ('kotlin/coroutines/Continuation')
	ptr @.tmr.1248, ; 1248 ('kotlin/coroutines/CoroutineContext$Key')
	ptr @.tmr.1249, ; 1249 ('kotlin/coroutines/CoroutineContext')
	ptr @.tmr.1250, ; 1250 ('androidx/viewpager2/widget/ViewPager2')
	ptr @.tmr.1251, ; 1251 ('androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback')
	ptr @.tmr.1252, ; 1252 ('androidx/viewpager2/widget/ViewPager2$PageTransformer')
	ptr @.tmr.1253, ; 1253 ('androidx/viewpager2/adapter/FragmentStateAdapter')
	ptr @.tmr.1254, ; 1254 ('androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback')
	ptr @.tmr.1255, ; 1255 ('androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener')
	ptr @.tmr.1256, ; 1256 ('androidx/viewpager2/adapter/FragmentViewHolder')
	ptr @.tmr.1257, ; 1257 ('crc64396a3fe5f8138e3f/KeepAliveService')
	ptr @.tmr.1258, ; 1258 ('androidx/browser/customtabs/CustomTabColorSchemeParams')
	ptr @.tmr.1259, ; 1259 ('androidx/browser/customtabs/CustomTabsIntent')
	ptr @.tmr.1260, ; 1260 ('androidx/browser/customtabs/CustomTabsIntent$Builder')
	ptr @.tmr.1261, ; 1261 ('androidx/browser/customtabs/CustomTabsSession')
	ptr @.tmr.1262, ; 1262 ('androidx/browser/customtabs/CustomTabsSession$PendingSession')
	ptr @.tmr.1263, ; 1263 ('androidx/browser/customtabs/EngagementSignalsCallback')
	ptr @.tmr.1264, ; 1264 ('androidx/drawerlayout/widget/DrawerLayout')
	ptr @.tmr.1265, ; 1265 ('androidx/drawerlayout/widget/DrawerLayout$DrawerListener')
	ptr @.tmr.1266, ; 1266 ('mono/androidx/drawerlayout/widget/DrawerLayout_DrawerListenerImplementor')
	ptr @.tmr.1267, ; 1267 ('androidx/drawerlayout/widget/DrawerLayout$LayoutParams')
	ptr @.tmr.1268, ; 1268 ('crc648e35430423bd4943/GLTextureView')
	ptr @.tmr.1269, ; 1269 ('crc648e35430423bd4943/GLTextureView_LogWriter')
	ptr @.tmr.1270, ; 1270 ('crc648e35430423bd4943/SKCanvasView')
	ptr @.tmr.1271, ; 1271 ('crc648e35430423bd4943/SKGLSurfaceView')
	ptr @.tmr.1272, ; 1272 ('crc648e35430423bd4943/SKGLSurfaceView_InternalRenderer')
	ptr @.tmr.1273, ; 1273 ('crc648e35430423bd4943/SKGLSurfaceViewRenderer')
	ptr @.tmr.1274, ; 1274 ('crc648e35430423bd4943/SKGLTextureView')
	ptr @.tmr.1275, ; 1275 ('crc648e35430423bd4943/SKGLTextureView_InternalRenderer')
	ptr @.tmr.1276, ; 1276 ('crc648e35430423bd4943/SKGLTextureViewRenderer')
	ptr @.tmr.1277, ; 1277 ('crc648e35430423bd4943/SKSurfaceView')
	ptr @.tmr.1278, ; 1278 ('androidx/constraintlayout/core/ArrayRow')
	ptr @.tmr.1279, ; 1279 ('androidx/constraintlayout/core/ArrayRow$ArrayRowVariables')
	ptr @.tmr.1280, ; 1280 ('androidx/constraintlayout/core/Cache')
	ptr @.tmr.1281, ; 1281 ('androidx/constraintlayout/core/LinearSystem')
	ptr @.tmr.1282, ; 1282 ('androidx/constraintlayout/core/Metrics')
	ptr @.tmr.1283, ; 1283 ('androidx/constraintlayout/core/SolverVariable')
	ptr @.tmr.1284, ; 1284 ('androidx/constraintlayout/core/SolverVariable$Type')
	ptr @.tmr.1285, ; 1285 ('androidx/constraintlayout/core/widgets/ConstraintAnchor')
	ptr @.tmr.1286, ; 1286 ('androidx/constraintlayout/core/widgets/ConstraintAnchor$Type')
	ptr @.tmr.1287, ; 1287 ('androidx/constraintlayout/core/widgets/ConstraintWidget')
	ptr @.tmr.1288, ; 1288 ('androidx/constraintlayout/core/widgets/ConstraintWidget$DimensionBehaviour')
	ptr @.tmr.1289, ; 1289 ('androidx/constraintlayout/core/widgets/ConstraintWidgetContainer')
	ptr @.tmr.1290, ; 1290 ('androidx/constraintlayout/core/widgets/Guideline')
	ptr @.tmr.1291, ; 1291 ('androidx/constraintlayout/core/widgets/HelperWidget')
	ptr @.tmr.1292, ; 1292 ('androidx/constraintlayout/core/widgets/Helper')
	ptr @.tmr.1293, ; 1293 ('androidx/constraintlayout/core/widgets/WidgetContainer')
	ptr @.tmr.1294, ; 1294 ('androidx/constraintlayout/core/widgets/analyzer/BasicMeasure')
	ptr @.tmr.1295, ; 1295 ('androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measure')
	ptr @.tmr.1296, ; 1296 ('androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measurer')
	ptr @.tmr.1297, ; 1297 ('androidx/constraintlayout/core/widgets/analyzer/ChainRun')
	ptr @.tmr.1298, ; 1298 ('androidx/constraintlayout/core/widgets/analyzer/DependencyGraph')
	ptr @.tmr.1299, ; 1299 ('androidx/constraintlayout/core/widgets/analyzer/DependencyNode')
	ptr @.tmr.1300, ; 1300 ('androidx/constraintlayout/core/widgets/analyzer/HorizontalWidgetRun')
	ptr @.tmr.1301, ; 1301 ('androidx/constraintlayout/core/widgets/analyzer/Dependency')
	ptr @.tmr.1302, ; 1302 ('androidx/constraintlayout/core/widgets/analyzer/VerticalWidgetRun')
	ptr @.tmr.1303, ; 1303 ('androidx/constraintlayout/core/widgets/analyzer/WidgetGroup')
	ptr @.tmr.1304, ; 1304 ('androidx/constraintlayout/core/widgets/analyzer/WidgetRun')
	ptr @.tmr.1305, ; 1305 ('androidx/constraintlayout/core/widgets/analyzer/WidgetRun$RunType')
	ptr @.tmr.1306, ; 1306 ('androidx/constraintlayout/core/state/CorePixelDp')
	ptr @.tmr.1307, ; 1307 ('androidx/constraintlayout/core/state/Interpolator')
	ptr @.tmr.1308, ; 1308 ('androidx/constraintlayout/core/state/Transition')
	ptr @.tmr.1309, ; 1309 ('androidx/constraintlayout/core/state/Transition$WidgetState')
	ptr @.tmr.1310, ; 1310 ('androidx/constraintlayout/core/state/WidgetFrame')
	ptr @.tmr.1311, ; 1311 ('androidx/constraintlayout/core/parser/CLArray')
	ptr @.tmr.1312, ; 1312 ('androidx/constraintlayout/core/parser/CLContainer')
	ptr @.tmr.1313, ; 1313 ('androidx/constraintlayout/core/parser/CLElement')
	ptr @.tmr.1314, ; 1314 ('androidx/constraintlayout/core/parser/CLObject')
	ptr @.tmr.1315, ; 1315 ('androidx/constraintlayout/core/motion/CustomAttribute')
	ptr @.tmr.1316, ; 1316 ('androidx/constraintlayout/core/motion/CustomAttribute$AttributeType')
	ptr @.tmr.1317, ; 1317 ('androidx/constraintlayout/core/motion/CustomVariable')
	ptr @.tmr.1318, ; 1318 ('androidx/constraintlayout/core/motion/Motion')
	ptr @.tmr.1319, ; 1319 ('androidx/constraintlayout/core/motion/MotionPaths')
	ptr @.tmr.1320, ; 1320 ('androidx/constraintlayout/core/motion/MotionWidget')
	ptr @.tmr.1321, ; 1321 ('androidx/constraintlayout/core/motion/utils/CurveFit')
	ptr @.tmr.1322, ; 1322 ('androidx/constraintlayout/core/motion/utils/FloatRect')
	ptr @.tmr.1323, ; 1323 ('androidx/constraintlayout/core/motion/utils/TypedValues')
	ptr @.tmr.1324, ; 1324 ('androidx/constraintlayout/core/motion/utils/KeyCache')
	ptr @.tmr.1325, ; 1325 ('androidx/constraintlayout/core/motion/utils/KeyFrameArray')
	ptr @.tmr.1326, ; 1326 ('androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomArray')
	ptr @.tmr.1327, ; 1327 ('androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomVar')
	ptr @.tmr.1328, ; 1328 ('androidx/constraintlayout/core/motion/utils/SplineSet')
	ptr @.tmr.1329, ; 1329 ('androidx/constraintlayout/core/motion/utils/TypedBundle')
	ptr @.tmr.1330, ; 1330 ('androidx/constraintlayout/core/motion/utils/ViewState')
	ptr @.tmr.1331, ; 1331 ('androidx/constraintlayout/core/motion/key/MotionKey')
	ptr @.tmr.1332 ; 1332 ('androidx/constraintlayout/core/motion/key/MotionKeyPosition')
], align 16

; Strings
@.tmr.0 = private unnamed_addr constant [29 x i8] c"org/xmlpull/v1/XmlPullParser\00", align 16
@.tmr.1 = private unnamed_addr constant [38 x i8] c"org/xmlpull/v1/XmlPullParserException\00", align 16
@.tmr.2 = private unnamed_addr constant [23 x i8] c"org/xml/sax/Attributes\00", align 16
@.tmr.3 = private unnamed_addr constant [27 x i8] c"org/xml/sax/ContentHandler\00", align 16
@.tmr.4 = private unnamed_addr constant [23 x i8] c"org/xml/sax/DTDHandler\00", align 16
@.tmr.5 = private unnamed_addr constant [27 x i8] c"org/xml/sax/EntityResolver\00", align 16
@.tmr.6 = private unnamed_addr constant [25 x i8] c"org/xml/sax/ErrorHandler\00", align 16
@.tmr.7 = private unnamed_addr constant [20 x i8] c"org/xml/sax/Locator\00", align 16
@.tmr.8 = private unnamed_addr constant [24 x i8] c"org/xml/sax/InputSource\00", align 16
@.tmr.9 = private unnamed_addr constant [22 x i8] c"org/xml/sax/XMLReader\00", align 16
@.tmr.10 = private unnamed_addr constant [25 x i8] c"org/xml/sax/SAXException\00", align 16
@.tmr.11 = private unnamed_addr constant [30 x i8] c"org/xml/sax/SAXParseException\00", align 16
@.tmr.12 = private unnamed_addr constant [32 x i8] c"javax/security/cert/Certificate\00", align 16
@.tmr.13 = private unnamed_addr constant [36 x i8] c"javax/security/cert/X509Certificate\00", align 16
@.tmr.14 = private unnamed_addr constant [28 x i8] c"javax/security/auth/Subject\00", align 16
@.tmr.15 = private unnamed_addr constant [24 x i8] c"javax/net/SocketFactory\00", align 16
@.tmr.16 = private unnamed_addr constant [33 x i8] c"javax/net/ssl/HttpsURLConnection\00", align 16
@.tmr.17 = private unnamed_addr constant [31 x i8] c"javax/net/ssl/HostnameVerifier\00", align 16
@.tmr.18 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/KeyManager\00", align 16
@.tmr.19 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/SSLSession\00", align 16
@.tmr.20 = private unnamed_addr constant [32 x i8] c"javax/net/ssl/SSLSessionContext\00", align 16
@.tmr.21 = private unnamed_addr constant [27 x i8] c"javax/net/ssl/TrustManager\00", align 16
@.tmr.22 = private unnamed_addr constant [32 x i8] c"javax/net/ssl/KeyManagerFactory\00", align 16
@.tmr.23 = private unnamed_addr constant [25 x i8] c"javax/net/ssl/SSLContext\00", align 16
@.tmr.24 = private unnamed_addr constant [31 x i8] c"javax/net/ssl/SSLSocketFactory\00", align 16
@.tmr.25 = private unnamed_addr constant [34 x i8] c"javax/net/ssl/TrustManagerFactory\00", align 16
@.tmr.26 = private unnamed_addr constant [39 x i8] c"javax/microedition/khronos/opengles/GL\00", align 16
@.tmr.27 = private unnamed_addr constant [41 x i8] c"javax/microedition/khronos/opengles/GL10\00", align 16
@.tmr.28 = private unnamed_addr constant [42 x i8] c"javax/microedition/khronos/egl/EGLContext\00", align 16
@.tmr.29 = private unnamed_addr constant [41 x i8] c"javax/microedition/khronos/egl/EGLConfig\00", align 16
@.tmr.30 = private unnamed_addr constant [42 x i8] c"javax/microedition/khronos/egl/EGLDisplay\00", align 16
@.tmr.31 = private unnamed_addr constant [42 x i8] c"javax/microedition/khronos/egl/EGLSurface\00", align 16
@.tmr.32 = private unnamed_addr constant [35 x i8] c"javax/microedition/khronos/egl/EGL\00", align 16
@.tmr.33 = private unnamed_addr constant [51 x i8] c"mono/internal/javax/microedition/khronos/egl/EGL10\00", align 16
@.tmr.34 = private unnamed_addr constant [37 x i8] c"javax/microedition/khronos/egl/EGL10\00", align 16
@.tmr.35 = private unnamed_addr constant [25 x i8] c"android/window/BackEvent\00", align 16
@.tmr.36 = private unnamed_addr constant [34 x i8] c"android/window/InputTransferToken\00", align 16
@.tmr.37 = private unnamed_addr constant [37 x i8] c"android/window/OnBackInvokedCallback\00", align 16
@.tmr.38 = private unnamed_addr constant [39 x i8] c"android/window/OnBackInvokedDispatcher\00", align 16
@.tmr.39 = private unnamed_addr constant [45 x i8] c"android/window/TrustedPresentationThresholds\00", align 16
@.tmr.40 = private unnamed_addr constant [29 x i8] c"android/webkit/CookieManager\00", align 16
@.tmr.41 = private unnamed_addr constant [29 x i8] c"android/webkit/ValueCallback\00", align 16
@.tmr.42 = private unnamed_addr constant [34 x i8] c"android/webkit/WebResourceRequest\00", align 16
@.tmr.43 = private unnamed_addr constant [39 x i8] c"android/webkit/RenderProcessGoneDetail\00", align 16
@.tmr.44 = private unnamed_addr constant [31 x i8] c"android/webkit/WebChromeClient\00", align 16
@.tmr.45 = private unnamed_addr constant [50 x i8] c"android/webkit/WebChromeClient$CustomViewCallback\00", align 16
@.tmr.46 = private unnamed_addr constant [49 x i8] c"android/webkit/WebChromeClient$FileChooserParams\00", align 16
@.tmr.47 = private unnamed_addr constant [26 x i8] c"android/webkit/WebMessage\00", align 16
@.tmr.48 = private unnamed_addr constant [32 x i8] c"android/webkit/WebResourceError\00", align 16
@.tmr.49 = private unnamed_addr constant [35 x i8] c"android/webkit/WebResourceResponse\00", align 16
@.tmr.50 = private unnamed_addr constant [27 x i8] c"android/webkit/WebSettings\00", align 16
@.tmr.51 = private unnamed_addr constant [23 x i8] c"android/webkit/WebView\00", align 16
@.tmr.52 = private unnamed_addr constant [29 x i8] c"android/webkit/WebViewClient\00", align 16
@.tmr.53 = private unnamed_addr constant [33 x i8] c"android/database/CharArrayBuffer\00", align 16
@.tmr.54 = private unnamed_addr constant [33 x i8] c"android/database/ContentObserver\00", align 16
@.tmr.55 = private unnamed_addr constant [33 x i8] c"android/database/DataSetObserver\00", align 16
@.tmr.56 = private unnamed_addr constant [24 x i8] c"android/database/Cursor\00", align 16
@.tmr.57 = private unnamed_addr constant [27 x i8] c"android/widget/AbsListView\00", align 16
@.tmr.58 = private unnamed_addr constant [44 x i8] c"android/widget/AbsListView$OnScrollListener\00", align 16
@.tmr.59 = private unnamed_addr constant [27 x i8] c"android/widget/AdapterView\00", align 16
@.tmr.60 = private unnamed_addr constant [47 x i8] c"android/widget/AdapterView$OnItemClickListener\00", align 16
@.tmr.61 = private unnamed_addr constant [63 x i8] c"mono/android/widget/AdapterView_OnItemClickListenerImplementor\00", align 16
@.tmr.62 = private unnamed_addr constant [51 x i8] c"android/widget/AdapterView$OnItemLongClickListener\00", align 16
@.tmr.63 = private unnamed_addr constant [50 x i8] c"android/widget/AdapterView$OnItemSelectedListener\00", align 16
@.tmr.64 = private unnamed_addr constant [36 x i8] c"android/widget/AutoCompleteTextView\00", align 16
@.tmr.65 = private unnamed_addr constant [27 x i8] c"android/widget/BaseAdapter\00", align 16
@.tmr.66 = private unnamed_addr constant [26 x i8] c"android/widget/DatePicker\00", align 16
@.tmr.67 = private unnamed_addr constant [24 x i8] c"android/widget/TextView\00", align 16
@.tmr.68 = private unnamed_addr constant [35 x i8] c"android/widget/TextView$BufferType\00", align 16
@.tmr.69 = private unnamed_addr constant [47 x i8] c"android/widget/TextView$OnEditorActionListener\00", align 16
@.tmr.70 = private unnamed_addr constant [63 x i8] c"mono/android/widget/TextView_OnEditorActionListenerImplementor\00", align 16
@.tmr.71 = private unnamed_addr constant [30 x i8] c"android/widget/AbsoluteLayout\00", align 16
@.tmr.72 = private unnamed_addr constant [26 x i8] c"android/widget/AbsSeekBar\00", align 16
@.tmr.73 = private unnamed_addr constant [22 x i8] c"android/widget/Button\00", align 16
@.tmr.74 = private unnamed_addr constant [24 x i8] c"android/widget/CheckBox\00", align 16
@.tmr.75 = private unnamed_addr constant [30 x i8] c"android/widget/CompoundButton\00", align 16
@.tmr.76 = private unnamed_addr constant [54 x i8] c"android/widget/CompoundButton$OnCheckedChangeListener\00", align 16
@.tmr.77 = private unnamed_addr constant [70 x i8] c"mono/android/widget/CompoundButton_OnCheckedChangeListenerImplementor\00", align 16
@.tmr.78 = private unnamed_addr constant [26 x i8] c"android/widget/EdgeEffect\00", align 16
@.tmr.79 = private unnamed_addr constant [24 x i8] c"android/widget/EditText\00", align 16
@.tmr.80 = private unnamed_addr constant [22 x i8] c"android/widget/Filter\00", align 16
@.tmr.81 = private unnamed_addr constant [36 x i8] c"android/widget/Filter$FilterResults\00", align 16
@.tmr.82 = private unnamed_addr constant [27 x i8] c"android/widget/FrameLayout\00", align 16
@.tmr.83 = private unnamed_addr constant [40 x i8] c"android/widget/FrameLayout$LayoutParams\00", align 16
@.tmr.84 = private unnamed_addr constant [36 x i8] c"android/widget/HorizontalScrollView\00", align 16
@.tmr.85 = private unnamed_addr constant [23 x i8] c"android/widget/Adapter\00", align 16
@.tmr.86 = private unnamed_addr constant [26 x i8] c"android/widget/Filterable\00", align 16
@.tmr.87 = private unnamed_addr constant [35 x i8] c"android/widget/FilterQueryProvider\00", align 16
@.tmr.88 = private unnamed_addr constant [27 x i8] c"android/widget/ListAdapter\00", align 16
@.tmr.89 = private unnamed_addr constant [27 x i8] c"android/widget/ImageButton\00", align 16
@.tmr.90 = private unnamed_addr constant [25 x i8] c"android/widget/ImageView\00", align 16
@.tmr.91 = private unnamed_addr constant [35 x i8] c"android/widget/ImageView$ScaleType\00", align 16
@.tmr.92 = private unnamed_addr constant [30 x i8] c"android/widget/SectionIndexer\00", align 16
@.tmr.93 = private unnamed_addr constant [30 x i8] c"android/widget/SpinnerAdapter\00", align 16
@.tmr.94 = private unnamed_addr constant [28 x i8] c"android/widget/LinearLayout\00", align 16
@.tmr.95 = private unnamed_addr constant [41 x i8] c"android/widget/LinearLayout$LayoutParams\00", align 16
@.tmr.96 = private unnamed_addr constant [24 x i8] c"android/widget/ListView\00", align 16
@.tmr.97 = private unnamed_addr constant [27 x i8] c"android/widget/ProgressBar\00", align 16
@.tmr.98 = private unnamed_addr constant [27 x i8] c"android/widget/RadioButton\00", align 16
@.tmr.99 = private unnamed_addr constant [27 x i8] c"android/widget/RemoteViews\00", align 16
@.tmr.100 = private unnamed_addr constant [26 x i8] c"android/widget/SearchView\00", align 16
@.tmr.101 = private unnamed_addr constant [23 x i8] c"android/widget/SeekBar\00", align 16
@.tmr.102 = private unnamed_addr constant [47 x i8] c"android/widget/SeekBar$OnSeekBarChangeListener\00", align 16
@.tmr.103 = private unnamed_addr constant [22 x i8] c"android/widget/Switch\00", align 16
@.tmr.104 = private unnamed_addr constant [26 x i8] c"android/widget/TimePicker\00", align 16
@.tmr.105 = private unnamed_addr constant [17 x i8] c"android/util/Log\00", align 16
@.tmr.106 = private unnamed_addr constant [28 x i8] c"android/util/DisplayMetrics\00", align 16
@.tmr.107 = private unnamed_addr constant [26 x i8] c"android/util/AttributeSet\00", align 16
@.tmr.108 = private unnamed_addr constant [18 x i8] c"android/util/Pair\00", align 16
@.tmr.109 = private unnamed_addr constant [19 x i8] c"android/util/SizeF\00", align 16
@.tmr.110 = private unnamed_addr constant [25 x i8] c"android/util/SparseArray\00", align 16
@.tmr.111 = private unnamed_addr constant [22 x i8] c"android/util/StateSet\00", align 16
@.tmr.112 = private unnamed_addr constant [24 x i8] c"android/util/TypedValue\00", align 16
@.tmr.113 = private unnamed_addr constant [41 x i8] c"mono/android/text/TextWatcherImplementor\00", align 16
@.tmr.114 = private unnamed_addr constant [18 x i8] c"android/text/Html\00", align 16
@.tmr.115 = private unnamed_addr constant [30 x i8] c"android/text/Html$ImageGetter\00", align 16
@.tmr.116 = private unnamed_addr constant [29 x i8] c"android/text/Html$TagHandler\00", align 16
@.tmr.117 = private unnamed_addr constant [22 x i8] c"android/text/Editable\00", align 16
@.tmr.118 = private unnamed_addr constant [22 x i8] c"android/text/GetChars\00", align 16
@.tmr.119 = private unnamed_addr constant [38 x i8] c"android/text/InputFilter$LengthFilter\00", align 16
@.tmr.120 = private unnamed_addr constant [25 x i8] c"android/text/InputFilter\00", align 16
@.tmr.121 = private unnamed_addr constant [24 x i8] c"android/text/NoCopySpan\00", align 16
@.tmr.122 = private unnamed_addr constant [23 x i8] c"android/text/Spannable\00", align 16
@.tmr.123 = private unnamed_addr constant [21 x i8] c"android/text/Spanned\00", align 16
@.tmr.124 = private unnamed_addr constant [36 x i8] c"android/text/TextDirectionHeuristic\00", align 16
@.tmr.125 = private unnamed_addr constant [25 x i8] c"android/text/TextWatcher\00", align 16
@.tmr.126 = private unnamed_addr constant [20 x i8] c"android/text/Layout\00", align 16
@.tmr.127 = private unnamed_addr constant [30 x i8] c"android/text/Layout$Alignment\00", align 16
@.tmr.128 = private unnamed_addr constant [29 x i8] c"android/text/SpannableString\00", align 16
@.tmr.129 = private unnamed_addr constant [36 x i8] c"android/text/SpannableStringBuilder\00", align 16
@.tmr.130 = private unnamed_addr constant [37 x i8] c"android/text/SpannableStringInternal\00", align 16
@.tmr.131 = private unnamed_addr constant [26 x i8] c"android/text/StaticLayout\00", align 16
@.tmr.132 = private unnamed_addr constant [34 x i8] c"android/text/StaticLayout$Builder\00", align 16
@.tmr.133 = private unnamed_addr constant [37 x i8] c"android/text/TextDirectionHeuristics\00", align 16
@.tmr.134 = private unnamed_addr constant [23 x i8] c"android/text/TextPaint\00", align 16
@.tmr.135 = private unnamed_addr constant [23 x i8] c"android/text/TextUtils\00", align 16
@.tmr.136 = private unnamed_addr constant [34 x i8] c"android/text/TextUtils$TruncateAt\00", align 16
@.tmr.137 = private unnamed_addr constant [39 x i8] c"android/text/style/BackgroundColorSpan\00", align 16
@.tmr.138 = private unnamed_addr constant [30 x i8] c"android/text/style/BulletSpan\00", align 16
@.tmr.139 = private unnamed_addr constant [34 x i8] c"android/text/style/CharacterStyle\00", align 16
@.tmr.140 = private unnamed_addr constant [33 x i8] c"android/text/style/ClickableSpan\00", align 16
@.tmr.141 = private unnamed_addr constant [39 x i8] c"android/text/style/ForegroundColorSpan\00", align 16
@.tmr.142 = private unnamed_addr constant [34 x i8] c"android/text/style/LineHeightSpan\00", align 16
@.tmr.143 = private unnamed_addr constant [34 x i8] c"android/text/style/ParagraphStyle\00", align 16
@.tmr.144 = private unnamed_addr constant [36 x i8] c"android/text/style/WrapTogetherSpan\00", align 16
@.tmr.145 = private unnamed_addr constant [39 x i8] c"android/text/style/MetricAffectingSpan\00", align 16
@.tmr.146 = private unnamed_addr constant [37 x i8] c"android/text/style/StrikethroughSpan\00", align 16
@.tmr.147 = private unnamed_addr constant [29 x i8] c"android/text/style/StyleSpan\00", align 16
@.tmr.148 = private unnamed_addr constant [33 x i8] c"android/text/style/SubscriptSpan\00", align 16
@.tmr.149 = private unnamed_addr constant [35 x i8] c"android/text/style/SuperscriptSpan\00", align 16
@.tmr.150 = private unnamed_addr constant [32 x i8] c"android/text/style/TypefaceSpan\00", align 16
@.tmr.151 = private unnamed_addr constant [33 x i8] c"android/text/style/UnderlineSpan\00", align 16
@.tmr.152 = private unnamed_addr constant [36 x i8] c"android/text/method/BaseKeyListener\00", align 16
@.tmr.153 = private unnamed_addr constant [38 x i8] c"android/text/method/DigitsKeyListener\00", align 16
@.tmr.154 = private unnamed_addr constant [32 x i8] c"android/text/method/KeyListener\00", align 16
@.tmr.155 = private unnamed_addr constant [35 x i8] c"android/text/method/MovementMethod\00", align 16
@.tmr.156 = private unnamed_addr constant [41 x i8] c"android/text/method/TransformationMethod\00", align 16
@.tmr.157 = private unnamed_addr constant [39 x i8] c"android/text/method/MetaKeyKeyListener\00", align 16
@.tmr.158 = private unnamed_addr constant [38 x i8] c"android/text/method/NumberKeyListener\00", align 16
@.tmr.159 = private unnamed_addr constant [31 x i8] c"android/text/format/DateFormat\00", align 16
@.tmr.160 = private unnamed_addr constant [37 x i8] c"android/preference/PreferenceManager\00", align 16
@.tmr.161 = private unnamed_addr constant [29 x i8] c"android/opengl/GLSurfaceView\00", align 16
@.tmr.162 = private unnamed_addr constant [38 x i8] c"android/opengl/GLSurfaceView$Renderer\00", align 16
@.tmr.163 = private unnamed_addr constant [29 x i8] c"android/opengl/GLDebugHelper\00", align 16
@.tmr.164 = private unnamed_addr constant [22 x i8] c"android/opengl/GLES10\00", align 16
@.tmr.165 = private unnamed_addr constant [22 x i8] c"android/opengl/GLES20\00", align 16
@.tmr.166 = private unnamed_addr constant [22 x i8] c"android/opengl/Matrix\00", align 16
@.tmr.167 = private unnamed_addr constant [19 x i8] c"android/os/Handler\00", align 16
@.tmr.168 = private unnamed_addr constant [19 x i8] c"android/os/Message\00", align 16
@.tmr.169 = private unnamed_addr constant [24 x i8] c"android/os/PowerManager\00", align 16
@.tmr.170 = private unnamed_addr constant [22 x i8] c"android/os/BaseBundle\00", align 16
@.tmr.171 = private unnamed_addr constant [18 x i8] c"android/os/Binder\00", align 16
@.tmr.172 = private unnamed_addr constant [17 x i8] c"android/os/Build\00", align 16
@.tmr.173 = private unnamed_addr constant [25 x i8] c"android/os/Build$VERSION\00", align 16
@.tmr.174 = private unnamed_addr constant [18 x i8] c"android/os/Bundle\00", align 16
@.tmr.175 = private unnamed_addr constant [30 x i8] c"android/os/CancellationSignal\00", align 16
@.tmr.176 = private unnamed_addr constant [23 x i8] c"android/os/Environment\00", align 16
@.tmr.177 = private unnamed_addr constant [34 x i8] c"android/os/IBinder$DeathRecipient\00", align 16
@.tmr.178 = private unnamed_addr constant [19 x i8] c"android/os/IBinder\00", align 16
@.tmr.179 = private unnamed_addr constant [45 x i8] c"android/os/IBinder$FrozenStateChangeCallback\00", align 16
@.tmr.180 = private unnamed_addr constant [22 x i8] c"android/os/IInterface\00", align 16
@.tmr.181 = private unnamed_addr constant [30 x i8] c"android/os/Parcelable$Creator\00", align 16
@.tmr.182 = private unnamed_addr constant [22 x i8] c"android/os/Parcelable\00", align 16
@.tmr.183 = private unnamed_addr constant [22 x i8] c"android/os/LocaleList\00", align 16
@.tmr.184 = private unnamed_addr constant [18 x i8] c"android/os/Looper\00", align 16
@.tmr.185 = private unnamed_addr constant [18 x i8] c"android/os/Parcel\00", align 16
@.tmr.186 = private unnamed_addr constant [29 x i8] c"android/os/PersistableBundle\00", align 16
@.tmr.187 = private unnamed_addr constant [28 x i8] c"android/media/ExifInterface\00", align 16
@.tmr.188 = private unnamed_addr constant [27 x i8] c"android/animation/Animator\00", align 16
@.tmr.189 = private unnamed_addr constant [44 x i8] c"android/animation/Animator$AnimatorListener\00", align 16
@.tmr.190 = private unnamed_addr constant [47 x i8] c"mono/android/animation/AnimatorEventDispatcher\00", align 16
@.tmr.191 = private unnamed_addr constant [32 x i8] c"android/animation/ValueAnimator\00", align 16
@.tmr.192 = private unnamed_addr constant [55 x i8] c"android/animation/ValueAnimator$AnimatorUpdateListener\00", align 16
@.tmr.193 = private unnamed_addr constant [71 x i8] c"mono/android/animation/ValueAnimator_AnimatorUpdateListenerImplementor\00", align 16
@.tmr.194 = private unnamed_addr constant [60 x i8] c"android/animation/ValueAnimator$DurationScaleChangeListener\00", align 16
@.tmr.195 = private unnamed_addr constant [42 x i8] c"android/animation/AnimatorListenerAdapter\00", align 16
@.tmr.196 = private unnamed_addr constant [35 x i8] c"android/animation/TimeInterpolator\00", align 16
@.tmr.197 = private unnamed_addr constant [40 x i8] c"android/view/WindowManager$LayoutParams\00", align 16
@.tmr.198 = private unnamed_addr constant [18 x i8] c"android/view/View\00", align 16
@.tmr.199 = private unnamed_addr constant [40 x i8] c"android/view/View$AccessibilityDelegate\00", align 16
@.tmr.200 = private unnamed_addr constant [36 x i8] c"android/view/View$DragShadowBuilder\00", align 16
@.tmr.201 = private unnamed_addr constant [30 x i8] c"android/view/View$MeasureSpec\00", align 16
@.tmr.202 = private unnamed_addr constant [46 x i8] c"android/view/View$OnAttachStateChangeListener\00", align 16
@.tmr.203 = private unnamed_addr constant [62 x i8] c"mono/android/view/View_OnAttachStateChangeListenerImplementor\00", align 16
@.tmr.204 = private unnamed_addr constant [34 x i8] c"android/view/View$OnClickListener\00", align 16
@.tmr.205 = private unnamed_addr constant [50 x i8] c"mono/android/view/View_OnClickListenerImplementor\00", align 16
@.tmr.206 = private unnamed_addr constant [33 x i8] c"android/view/View$OnDragListener\00", align 16
@.tmr.207 = private unnamed_addr constant [40 x i8] c"android/view/View$OnFocusChangeListener\00", align 16
@.tmr.208 = private unnamed_addr constant [56 x i8] c"mono/android/view/View_OnFocusChangeListenerImplementor\00", align 16
@.tmr.209 = private unnamed_addr constant [34 x i8] c"android/view/View$OnHoverListener\00", align 16
@.tmr.210 = private unnamed_addr constant [32 x i8] c"android/view/View$OnKeyListener\00", align 16
@.tmr.211 = private unnamed_addr constant [48 x i8] c"mono/android/view/View_OnKeyListenerImplementor\00", align 16
@.tmr.212 = private unnamed_addr constant [41 x i8] c"android/view/View$OnLayoutChangeListener\00", align 16
@.tmr.213 = private unnamed_addr constant [57 x i8] c"mono/android/view/View_OnLayoutChangeListenerImplementor\00", align 16
@.tmr.214 = private unnamed_addr constant [38 x i8] c"android/view/View$OnLongClickListener\00", align 16
@.tmr.215 = private unnamed_addr constant [41 x i8] c"android/view/View$OnScrollChangeListener\00", align 16
@.tmr.216 = private unnamed_addr constant [57 x i8] c"mono/android/view/View_OnScrollChangeListenerImplementor\00", align 16
@.tmr.217 = private unnamed_addr constant [34 x i8] c"android/view/View$OnTouchListener\00", align 16
@.tmr.218 = private unnamed_addr constant [50 x i8] c"mono/android/view/View_OnTouchListenerImplementor\00", align 16
@.tmr.219 = private unnamed_addr constant [22 x i8] c"android/view/KeyEvent\00", align 16
@.tmr.220 = private unnamed_addr constant [28 x i8] c"android/view/LayoutInflater\00", align 16
@.tmr.221 = private unnamed_addr constant [25 x i8] c"android/view/MotionEvent\00", align 16
@.tmr.222 = private unnamed_addr constant [30 x i8] c"android/view/ViewTreeObserver\00", align 16
@.tmr.223 = private unnamed_addr constant [53 x i8] c"android/view/ViewTreeObserver$OnGlobalLayoutListener\00", align 16
@.tmr.224 = private unnamed_addr constant [20 x i8] c"android/view/Window\00", align 16
@.tmr.225 = private unnamed_addr constant [29 x i8] c"android/view/Window$Callback\00", align 16
@.tmr.226 = private unnamed_addr constant [24 x i8] c"android/view/ActionMode\00", align 16
@.tmr.227 = private unnamed_addr constant [33 x i8] c"android/view/ActionMode$Callback\00", align 16
@.tmr.228 = private unnamed_addr constant [28 x i8] c"android/view/ActionProvider\00", align 16
@.tmr.229 = private unnamed_addr constant [27 x i8] c"android/view/Choreographer\00", align 16
@.tmr.230 = private unnamed_addr constant [25 x i8] c"android/view/ContentInfo\00", align 16
@.tmr.231 = private unnamed_addr constant [33 x i8] c"android/view/ContextThemeWrapper\00", align 16
@.tmr.232 = private unnamed_addr constant [21 x i8] c"android/view/Display\00", align 16
@.tmr.233 = private unnamed_addr constant [23 x i8] c"android/view/DragEvent\00", align 16
@.tmr.234 = private unnamed_addr constant [29 x i8] c"android/view/GestureDetector\00", align 16
@.tmr.235 = private unnamed_addr constant [49 x i8] c"android/view/GestureDetector$OnDoubleTapListener\00", align 16
@.tmr.236 = private unnamed_addr constant [47 x i8] c"android/view/GestureDetector$OnGestureListener\00", align 16
@.tmr.237 = private unnamed_addr constant [41 x i8] c"android/view/ContextMenu$ContextMenuInfo\00", align 16
@.tmr.238 = private unnamed_addr constant [25 x i8] c"android/view/ContextMenu\00", align 16
@.tmr.239 = private unnamed_addr constant [18 x i8] c"android/view/Menu\00", align 16
@.tmr.240 = private unnamed_addr constant [45 x i8] c"android/view/MenuItem$OnActionExpandListener\00", align 16
@.tmr.241 = private unnamed_addr constant [46 x i8] c"android/view/MenuItem$OnMenuItemClickListener\00", align 16
@.tmr.242 = private unnamed_addr constant [22 x i8] c"android/view/MenuItem\00", align 16
@.tmr.243 = private unnamed_addr constant [24 x i8] c"android/view/InputEvent\00", align 16
@.tmr.244 = private unnamed_addr constant [21 x i8] c"android/view/SubMenu\00", align 16
@.tmr.245 = private unnamed_addr constant [41 x i8] c"android/view/SurfaceControlInputReceiver\00", align 16
@.tmr.246 = private unnamed_addr constant [36 x i8] c"android/view/SurfaceHolder$Callback\00", align 16
@.tmr.247 = private unnamed_addr constant [27 x i8] c"android/view/SurfaceHolder\00", align 16
@.tmr.248 = private unnamed_addr constant [25 x i8] c"android/view/ViewManager\00", align 16
@.tmr.249 = private unnamed_addr constant [24 x i8] c"android/view/ViewParent\00", align 16
@.tmr.250 = private unnamed_addr constant [45 x i8] c"android/view/WindowInsetsAnimationController\00", align 16
@.tmr.251 = private unnamed_addr constant [50 x i8] c"android/view/WindowInsetsAnimationControlListener\00", align 16
@.tmr.252 = private unnamed_addr constant [36 x i8] c"android/view/WindowInsetsController\00", align 16
@.tmr.253 = private unnamed_addr constant [72 x i8] c"android/view/WindowInsetsController$OnControllableInsetsChangedListener\00", align 16
@.tmr.254 = private unnamed_addr constant [27 x i8] c"android/view/WindowManager\00", align 16
@.tmr.255 = private unnamed_addr constant [35 x i8] c"android/view/KeyboardShortcutGroup\00", align 16
@.tmr.256 = private unnamed_addr constant [34 x i8] c"android/view/KeyboardShortcutInfo\00", align 16
@.tmr.257 = private unnamed_addr constant [26 x i8] c"android/view/MenuInflater\00", align 16
@.tmr.258 = private unnamed_addr constant [38 x i8] c"android/view/OrientationEventListener\00", align 16
@.tmr.259 = private unnamed_addr constant [34 x i8] c"android/view/ScaleGestureDetector\00", align 16
@.tmr.260 = private unnamed_addr constant [57 x i8] c"android/view/ScaleGestureDetector$OnScaleGestureListener\00", align 16
@.tmr.261 = private unnamed_addr constant [63 x i8] c"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener\00", align 16
@.tmr.262 = private unnamed_addr constant [25 x i8] c"android/view/SearchEvent\00", align 16
@.tmr.263 = private unnamed_addr constant [21 x i8] c"android/view/Surface\00", align 16
@.tmr.264 = private unnamed_addr constant [28 x i8] c"android/view/SurfaceControl\00", align 16
@.tmr.265 = private unnamed_addr constant [25 x i8] c"android/view/SurfaceView\00", align 16
@.tmr.266 = private unnamed_addr constant [25 x i8] c"android/view/TextureView\00", align 16
@.tmr.267 = private unnamed_addr constant [48 x i8] c"android/view/TextureView$SurfaceTextureListener\00", align 16
@.tmr.268 = private unnamed_addr constant [31 x i8] c"android/view/ViewConfiguration\00", align 16
@.tmr.269 = private unnamed_addr constant [23 x i8] c"android/view/ViewGroup\00", align 16
@.tmr.270 = private unnamed_addr constant [36 x i8] c"android/view/ViewGroup$LayoutParams\00", align 16
@.tmr.271 = private unnamed_addr constant [42 x i8] c"android/view/ViewGroup$MarginLayoutParams\00", align 16
@.tmr.272 = private unnamed_addr constant [49 x i8] c"android/view/ViewGroup$OnHierarchyChangeListener\00", align 16
@.tmr.273 = private unnamed_addr constant [65 x i8] c"mono/android/view/ViewGroup_OnHierarchyChangeListenerImplementor\00", align 16
@.tmr.274 = private unnamed_addr constant [34 x i8] c"android/view/ViewPropertyAnimator\00", align 16
@.tmr.275 = private unnamed_addr constant [27 x i8] c"android/view/ViewStructure\00", align 16
@.tmr.276 = private unnamed_addr constant [26 x i8] c"android/view/WindowInsets\00", align 16
@.tmr.277 = private unnamed_addr constant [35 x i8] c"android/view/WindowInsetsAnimation\00", align 16
@.tmr.278 = private unnamed_addr constant [42 x i8] c"android/view/WindowInsetsAnimation$Bounds\00", align 16
@.tmr.279 = private unnamed_addr constant [27 x i8] c"android/view/WindowMetrics\00", align 16
@.tmr.280 = private unnamed_addr constant [50 x i8] c"android/view/contentcapture/ContentCaptureSession\00", align 16
@.tmr.281 = private unnamed_addr constant [33 x i8] c"android/view/autofill/AutofillId\00", align 16
@.tmr.282 = private unnamed_addr constant [33 x i8] c"android/view/animation/Animation\00", align 16
@.tmr.283 = private unnamed_addr constant [51 x i8] c"android/view/animation/Animation$AnimationListener\00", align 16
@.tmr.284 = private unnamed_addr constant [67 x i8] c"mono/android/view/animation/Animation_AnimationListenerImplementor\00", align 16
@.tmr.285 = private unnamed_addr constant [36 x i8] c"android/view/animation/AnimationSet\00", align 16
@.tmr.286 = private unnamed_addr constant [38 x i8] c"android/view/animation/AnimationUtils\00", align 16
@.tmr.287 = private unnamed_addr constant [40 x i8] c"android/view/animation/BaseInterpolator\00", align 16
@.tmr.288 = private unnamed_addr constant [46 x i8] c"android/view/animation/DecelerateInterpolator\00", align 16
@.tmr.289 = private unnamed_addr constant [36 x i8] c"android/view/animation/Interpolator\00", align 16
@.tmr.290 = private unnamed_addr constant [42 x i8] c"android/view/animation/LinearInterpolator\00", align 16
@.tmr.291 = private unnamed_addr constant [44 x i8] c"android/view/inputmethod/InputMethodManager\00", align 16
@.tmr.292 = private unnamed_addr constant [46 x i8] c"android/view/accessibility/AccessibilityEvent\00", align 16
@.tmr.293 = private unnamed_addr constant [49 x i8] c"android/view/accessibility/AccessibilityNodeInfo\00", align 16
@.tmr.294 = private unnamed_addr constant [68 x i8] c"android/view/accessibility/AccessibilityNodeInfo$ExtraRenderingInfo\00", align 16
@.tmr.295 = private unnamed_addr constant [47 x i8] c"android/view/accessibility/AccessibilityRecord\00", align 16
@.tmr.296 = private unnamed_addr constant [51 x i8] c"android/view/accessibility/AccessibilityWindowInfo\00", align 16
@.tmr.297 = private unnamed_addr constant [40 x i8] c"mono/android/runtime/InputStreamAdapter\00", align 16
@.tmr.298 = private unnamed_addr constant [31 x i8] c"mono/android/runtime/JavaArray\00", align 16
@.tmr.299 = private unnamed_addr constant [21 x i8] c"java/util/Collection\00", align 16
@.tmr.300 = private unnamed_addr constant [18 x i8] c"java/util/HashMap\00", align 16
@.tmr.301 = private unnamed_addr constant [20 x i8] c"java/util/ArrayList\00", align 16
@.tmr.302 = private unnamed_addr constant [32 x i8] c"mono/android/runtime/JavaObject\00", align 16
@.tmr.303 = private unnamed_addr constant [35 x i8] c"android/runtime/JavaProxyThrowable\00", align 16
@.tmr.304 = private unnamed_addr constant [18 x i8] c"java/util/HashSet\00", align 16
@.tmr.305 = private unnamed_addr constant [41 x i8] c"mono/android/runtime/OutputStreamAdapter\00", align 16
@.tmr.306 = private unnamed_addr constant [36 x i8] c"android/runtime/XmlReaderPullParser\00", align 16
@.tmr.307 = private unnamed_addr constant [16 x i8] c"android/net/Uri\00", align 16
@.tmr.308 = private unnamed_addr constant [24 x i8] c"android/graphics/Bitmap\00", align 16
@.tmr.309 = private unnamed_addr constant [39 x i8] c"android/graphics/Bitmap$CompressFormat\00", align 16
@.tmr.310 = private unnamed_addr constant [31 x i8] c"android/graphics/Bitmap$Config\00", align 16
@.tmr.311 = private unnamed_addr constant [24 x i8] c"android/graphics/Canvas\00", align 16
@.tmr.312 = private unnamed_addr constant [31 x i8] c"android/graphics/BitmapFactory\00", align 16
@.tmr.313 = private unnamed_addr constant [30 x i8] c"android/graphics/BitmapShader\00", align 16
@.tmr.314 = private unnamed_addr constant [27 x i8] c"android/graphics/BlendMode\00", align 16
@.tmr.315 = private unnamed_addr constant [32 x i8] c"android/graphics/BlurMaskFilter\00", align 16
@.tmr.316 = private unnamed_addr constant [37 x i8] c"android/graphics/BlurMaskFilter$Blur\00", align 16
@.tmr.317 = private unnamed_addr constant [29 x i8] c"android/graphics/ColorFilter\00", align 16
@.tmr.318 = private unnamed_addr constant [23 x i8] c"android/graphics/Color\00", align 16
@.tmr.319 = private unnamed_addr constant [32 x i8] c"android/graphics/DashPathEffect\00", align 16
@.tmr.320 = private unnamed_addr constant [24 x i8] c"android/graphics/Insets\00", align 16
@.tmr.321 = private unnamed_addr constant [32 x i8] c"android/graphics/LinearGradient\00", align 16
@.tmr.322 = private unnamed_addr constant [28 x i8] c"android/graphics/MaskFilter\00", align 16
@.tmr.323 = private unnamed_addr constant [24 x i8] c"android/graphics/Matrix\00", align 16
@.tmr.324 = private unnamed_addr constant [23 x i8] c"android/graphics/Paint\00", align 16
@.tmr.325 = private unnamed_addr constant [27 x i8] c"android/graphics/Paint$Cap\00", align 16
@.tmr.326 = private unnamed_addr constant [35 x i8] c"android/graphics/Paint$FontMetrics\00", align 16
@.tmr.327 = private unnamed_addr constant [38 x i8] c"android/graphics/Paint$FontMetricsInt\00", align 16
@.tmr.328 = private unnamed_addr constant [28 x i8] c"android/graphics/Paint$Join\00", align 16
@.tmr.329 = private unnamed_addr constant [29 x i8] c"android/graphics/Paint$Style\00", align 16
@.tmr.330 = private unnamed_addr constant [22 x i8] c"android/graphics/Path\00", align 16
@.tmr.331 = private unnamed_addr constant [32 x i8] c"android/graphics/Path$Direction\00", align 16
@.tmr.332 = private unnamed_addr constant [31 x i8] c"android/graphics/Path$FillType\00", align 16
@.tmr.333 = private unnamed_addr constant [28 x i8] c"android/graphics/PathEffect\00", align 16
@.tmr.334 = private unnamed_addr constant [23 x i8] c"android/graphics/Point\00", align 16
@.tmr.335 = private unnamed_addr constant [24 x i8] c"android/graphics/PointF\00", align 16
@.tmr.336 = private unnamed_addr constant [28 x i8] c"android/graphics/PorterDuff\00", align 16
@.tmr.337 = private unnamed_addr constant [33 x i8] c"android/graphics/PorterDuff$Mode\00", align 16
@.tmr.338 = private unnamed_addr constant [36 x i8] c"android/graphics/PorterDuffXfermode\00", align 16
@.tmr.339 = private unnamed_addr constant [32 x i8] c"android/graphics/RadialGradient\00", align 16
@.tmr.340 = private unnamed_addr constant [33 x i8] c"android/graphics/RecordingCanvas\00", align 16
@.tmr.341 = private unnamed_addr constant [22 x i8] c"android/graphics/Rect\00", align 16
@.tmr.342 = private unnamed_addr constant [23 x i8] c"android/graphics/RectF\00", align 16
@.tmr.343 = private unnamed_addr constant [24 x i8] c"android/graphics/Region\00", align 16
@.tmr.344 = private unnamed_addr constant [27 x i8] c"android/graphics/Region$Op\00", align 16
@.tmr.345 = private unnamed_addr constant [30 x i8] c"android/graphics/RenderEffect\00", align 16
@.tmr.346 = private unnamed_addr constant [28 x i8] c"android/graphics/RenderNode\00", align 16
@.tmr.347 = private unnamed_addr constant [24 x i8] c"android/graphics/Shader\00", align 16
@.tmr.348 = private unnamed_addr constant [33 x i8] c"android/graphics/Shader$TileMode\00", align 16
@.tmr.349 = private unnamed_addr constant [32 x i8] c"android/graphics/SurfaceTexture\00", align 16
@.tmr.350 = private unnamed_addr constant [26 x i8] c"android/graphics/Typeface\00", align 16
@.tmr.351 = private unnamed_addr constant [26 x i8] c"android/graphics/Xfermode\00", align 16
@.tmr.352 = private unnamed_addr constant [35 x i8] c"android/graphics/drawable/Drawable\00", align 16
@.tmr.353 = private unnamed_addr constant [49 x i8] c"android/graphics/drawable/Drawable$ConstantState\00", align 16
@.tmr.354 = private unnamed_addr constant [44 x i8] c"android/graphics/drawable/DrawableContainer\00", align 16
@.tmr.355 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/InsetDrawable\00", align 16
@.tmr.356 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/LayerDrawable\00", align 16
@.tmr.357 = private unnamed_addr constant [44 x i8] c"android/graphics/drawable/AnimationDrawable\00", align 16
@.tmr.358 = private unnamed_addr constant [41 x i8] c"android/graphics/drawable/BitmapDrawable\00", align 16
@.tmr.359 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/ColorDrawable\00", align 16
@.tmr.360 = private unnamed_addr constant [42 x i8] c"android/graphics/drawable/DrawableWrapper\00", align 16
@.tmr.361 = private unnamed_addr constant [43 x i8] c"android/graphics/drawable/GradientDrawable\00", align 16
@.tmr.362 = private unnamed_addr constant [55 x i8] c"android/graphics/drawable/GradientDrawable$Orientation\00", align 16
@.tmr.363 = private unnamed_addr constant [37 x i8] c"android/graphics/drawable/Animatable\00", align 16
@.tmr.364 = private unnamed_addr constant [31 x i8] c"android/graphics/drawable/Icon\00", align 16
@.tmr.365 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/PaintDrawable\00", align 16
@.tmr.366 = private unnamed_addr constant [41 x i8] c"android/graphics/drawable/RippleDrawable\00", align 16
@.tmr.367 = private unnamed_addr constant [40 x i8] c"android/graphics/drawable/ShapeDrawable\00", align 16
@.tmr.368 = private unnamed_addr constant [54 x i8] c"android/graphics/drawable/ShapeDrawable$ShaderFactory\00", align 16
@.tmr.369 = private unnamed_addr constant [44 x i8] c"android/graphics/drawable/StateListDrawable\00", align 16
@.tmr.370 = private unnamed_addr constant [43 x i8] c"android/graphics/drawable/shapes/OvalShape\00", align 16
@.tmr.371 = private unnamed_addr constant [43 x i8] c"android/graphics/drawable/shapes/RectShape\00", align 16
@.tmr.372 = private unnamed_addr constant [39 x i8] c"android/graphics/drawable/shapes/Shape\00", align 16
@.tmr.373 = private unnamed_addr constant [32 x i8] c"android/content/ContentProvider\00", align 16
@.tmr.374 = private unnamed_addr constant [30 x i8] c"android/content/ContentValues\00", align 16
@.tmr.375 = private unnamed_addr constant [24 x i8] c"android/content/Context\00", align 16
@.tmr.376 = private unnamed_addr constant [23 x i8] c"android/content/Intent\00", align 16
@.tmr.377 = private unnamed_addr constant [34 x i8] c"android/content/BroadcastReceiver\00", align 16
@.tmr.378 = private unnamed_addr constant [25 x i8] c"android/content/ClipData\00", align 16
@.tmr.379 = private unnamed_addr constant [30 x i8] c"android/content/ClipData$Item\00", align 16
@.tmr.380 = private unnamed_addr constant [32 x i8] c"android/content/ClipDescription\00", align 16
@.tmr.381 = private unnamed_addr constant [30 x i8] c"android/content/ComponentName\00", align 16
@.tmr.382 = private unnamed_addr constant [32 x i8] c"android/content/ContentResolver\00", align 16
@.tmr.383 = private unnamed_addr constant [31 x i8] c"android/content/ContextWrapper\00", align 16
@.tmr.384 = private unnamed_addr constant [49 x i8] c"android/content/DialogInterface$OnCancelListener\00", align 16
@.tmr.385 = private unnamed_addr constant [65 x i8] c"mono/android/content/DialogInterface_OnCancelListenerImplementor\00", align 16
@.tmr.386 = private unnamed_addr constant [48 x i8] c"android/content/DialogInterface$OnClickListener\00", align 16
@.tmr.387 = private unnamed_addr constant [64 x i8] c"mono/android/content/DialogInterface_OnClickListenerImplementor\00", align 16
@.tmr.388 = private unnamed_addr constant [50 x i8] c"android/content/DialogInterface$OnDismissListener\00", align 16
@.tmr.389 = private unnamed_addr constant [66 x i8] c"mono/android/content/DialogInterface_OnDismissListenerImplementor\00", align 16
@.tmr.390 = private unnamed_addr constant [46 x i8] c"android/content/DialogInterface$OnKeyListener\00", align 16
@.tmr.391 = private unnamed_addr constant [59 x i8] c"android/content/DialogInterface$OnMultiChoiceClickListener\00", align 16
@.tmr.392 = private unnamed_addr constant [47 x i8] c"android/content/DialogInterface$OnShowListener\00", align 16
@.tmr.393 = private unnamed_addr constant [63 x i8] c"mono/android/content/DialogInterface_OnShowListenerImplementor\00", align 16
@.tmr.394 = private unnamed_addr constant [32 x i8] c"android/content/DialogInterface\00", align 16
@.tmr.395 = private unnamed_addr constant [29 x i8] c"android/content/IntentFilter\00", align 16
@.tmr.396 = private unnamed_addr constant [29 x i8] c"android/content/IntentSender\00", align 16
@.tmr.397 = private unnamed_addr constant [41 x i8] c"android/content/SharedPreferences$Editor\00", align 16
@.tmr.398 = private unnamed_addr constant [67 x i8] c"android/content/SharedPreferences$OnSharedPreferenceChangeListener\00", align 16
@.tmr.399 = private unnamed_addr constant [34 x i8] c"android/content/SharedPreferences\00", align 16
@.tmr.400 = private unnamed_addr constant [38 x i8] c"android/content/res/XmlResourceParser\00", align 16
@.tmr.401 = private unnamed_addr constant [33 x i8] c"android/content/res/AssetManager\00", align 16
@.tmr.402 = private unnamed_addr constant [35 x i8] c"android/content/res/ColorStateList\00", align 16
@.tmr.403 = private unnamed_addr constant [34 x i8] c"android/content/res/Configuration\00", align 16
@.tmr.404 = private unnamed_addr constant [30 x i8] c"android/content/res/Resources\00", align 16
@.tmr.405 = private unnamed_addr constant [36 x i8] c"android/content/res/Resources$Theme\00", align 16
@.tmr.406 = private unnamed_addr constant [31 x i8] c"android/content/res/TypedArray\00", align 16
@.tmr.407 = private unnamed_addr constant [34 x i8] c"android/content/pm/PackageManager\00", align 16
@.tmr.408 = private unnamed_addr constant [35 x i8] c"android/content/pm/ApplicationInfo\00", align 16
@.tmr.409 = private unnamed_addr constant [37 x i8] c"android/content/pm/ConfigurationInfo\00", align 16
@.tmr.410 = private unnamed_addr constant [31 x i8] c"android/content/pm/PackageInfo\00", align 16
@.tmr.411 = private unnamed_addr constant [35 x i8] c"android/content/pm/PackageItemInfo\00", align 16
@.tmr.412 = private unnamed_addr constant [32 x i8] c"android/content/pm/ShortcutInfo\00", align 16
@.tmr.413 = private unnamed_addr constant [40 x i8] c"android/content/pm/ShortcutInfo$Builder\00", align 16
@.tmr.414 = private unnamed_addr constant [35 x i8] c"android/content/pm/ShortcutManager\00", align 16
@.tmr.415 = private unnamed_addr constant [29 x i8] c"android/content/pm/Signature\00", align 16
@.tmr.416 = private unnamed_addr constant [21 x i8] c"android/app/Activity\00", align 16
@.tmr.417 = private unnamed_addr constant [28 x i8] c"android/app/ActivityManager\00", align 16
@.tmr.418 = private unnamed_addr constant [24 x i8] c"android/app/AlertDialog\00", align 16
@.tmr.419 = private unnamed_addr constant [32 x i8] c"android/app/AlertDialog$Builder\00", align 16
@.tmr.420 = private unnamed_addr constant [24 x i8] c"android/app/Application\00", align 16
@.tmr.421 = private unnamed_addr constant [51 x i8] c"android/app/Application$ActivityLifecycleCallbacks\00", align 16
@.tmr.422 = private unnamed_addr constant [29 x i8] c"android/app/DatePickerDialog\00", align 16
@.tmr.423 = private unnamed_addr constant [47 x i8] c"android/app/DatePickerDialog$OnDateSetListener\00", align 16
@.tmr.424 = private unnamed_addr constant [63 x i8] c"mono/android/app/DatePickerDialog_OnDateSetListenerImplementor\00", align 16
@.tmr.425 = private unnamed_addr constant [19 x i8] c"android/app/Dialog\00", align 16
@.tmr.426 = private unnamed_addr constant [29 x i8] c"android/app/TimePickerDialog\00", align 16
@.tmr.427 = private unnamed_addr constant [47 x i8] c"android/app/TimePickerDialog$OnTimeSetListener\00", align 16
@.tmr.428 = private unnamed_addr constant [63 x i8] c"mono/android/app/TimePickerDialog_OnTimeSetListenerImplementor\00", align 16
@.tmr.429 = private unnamed_addr constant [26 x i8] c"android/app/UiModeManager\00", align 16
@.tmr.430 = private unnamed_addr constant [26 x i8] c"android/app/PendingIntent\00", align 16
@.tmr.431 = private unnamed_addr constant [27 x i8] c"android/app/SearchableInfo\00", align 16
@.tmr.432 = private unnamed_addr constant [20 x i8] c"android/app/Service\00", align 16
@.tmr.433 = private unnamed_addr constant [21 x i8] c"java/text/DateFormat\00", align 16
@.tmr.434 = private unnamed_addr constant [27 x i8] c"java/text/SimpleDateFormat\00", align 16
@.tmr.435 = private unnamed_addr constant [17 x i8] c"java/text/Format\00", align 16
@.tmr.436 = private unnamed_addr constant [26 x i8] c"java/net/ConnectException\00", align 16
@.tmr.437 = private unnamed_addr constant [27 x i8] c"java/net/HttpURLConnection\00", align 16
@.tmr.438 = private unnamed_addr constant [27 x i8] c"java/net/InetSocketAddress\00", align 16
@.tmr.439 = private unnamed_addr constant [27 x i8] c"java/net/ProtocolException\00", align 16
@.tmr.440 = private unnamed_addr constant [15 x i8] c"java/net/Proxy\00", align 1
@.tmr.441 = private unnamed_addr constant [20 x i8] c"java/net/Proxy$Type\00", align 16
@.tmr.442 = private unnamed_addr constant [23 x i8] c"java/net/SocketAddress\00", align 16
@.tmr.443 = private unnamed_addr constant [25 x i8] c"java/net/SocketException\00", align 16
@.tmr.444 = private unnamed_addr constant [32 x i8] c"java/net/SocketTimeoutException\00", align 16
@.tmr.445 = private unnamed_addr constant [33 x i8] c"java/net/UnknownServiceException\00", align 16
@.tmr.446 = private unnamed_addr constant [13 x i8] c"java/net/URL\00", align 1
@.tmr.447 = private unnamed_addr constant [23 x i8] c"java/net/URLConnection\00", align 16
@.tmr.448 = private unnamed_addr constant [18 x i8] c"java/security/Key\00", align 16
@.tmr.449 = private unnamed_addr constant [24 x i8] c"java/security/Principal\00", align 16
@.tmr.450 = private unnamed_addr constant [25 x i8] c"java/security/PrivateKey\00", align 16
@.tmr.451 = private unnamed_addr constant [25 x i8] c"java/security/KeyFactory\00", align 16
@.tmr.452 = private unnamed_addr constant [23 x i8] c"java/security/KeyStore\00", align 16
@.tmr.453 = private unnamed_addr constant [27 x i8] c"java/security/SecureRandom\00", align 16
@.tmr.454 = private unnamed_addr constant [34 x i8] c"java/security/spec/EncodedKeySpec\00", align 16
@.tmr.455 = private unnamed_addr constant [27 x i8] c"java/security/spec/KeySpec\00", align 16
@.tmr.456 = private unnamed_addr constant [39 x i8] c"java/security/spec/PKCS8EncodedKeySpec\00", align 16
@.tmr.457 = private unnamed_addr constant [31 x i8] c"java/security/cert/Certificate\00", align 16
@.tmr.458 = private unnamed_addr constant [16 x i8] c"java/nio/Buffer\00", align 16
@.tmr.459 = private unnamed_addr constant [21 x i8] c"java/nio/FloatBuffer\00", align 16
@.tmr.460 = private unnamed_addr constant [19 x i8] c"java/nio/IntBuffer\00", align 16
@.tmr.461 = private unnamed_addr constant [30 x i8] c"java/nio/channels/FileChannel\00", align 16
@.tmr.462 = private unnamed_addr constant [51 x i8] c"java/nio/channels/spi/AbstractInterruptibleChannel\00", align 16
@.tmr.463 = private unnamed_addr constant [13 x i8] c"java/io/File\00", align 1
@.tmr.464 = private unnamed_addr constant [23 x i8] c"java/io/FileDescriptor\00", align 16
@.tmr.465 = private unnamed_addr constant [24 x i8] c"java/io/FileInputStream\00", align 16
@.tmr.466 = private unnamed_addr constant [30 x i8] c"java/io/FileNotFoundException\00", align 16
@.tmr.467 = private unnamed_addr constant [18 x i8] c"java/io/Closeable\00", align 16
@.tmr.468 = private unnamed_addr constant [20 x i8] c"java/io/InputStream\00", align 16
@.tmr.469 = private unnamed_addr constant [31 x i8] c"java/io/InterruptedIOException\00", align 16
@.tmr.470 = private unnamed_addr constant [20 x i8] c"java/io/IOException\00", align 16
@.tmr.471 = private unnamed_addr constant [21 x i8] c"java/io/Serializable\00", align 16
@.tmr.472 = private unnamed_addr constant [21 x i8] c"java/io/OutputStream\00", align 16
@.tmr.473 = private unnamed_addr constant [20 x i8] c"java/io/PrintWriter\00", align 16
@.tmr.474 = private unnamed_addr constant [25 x i8] c"java/io/RandomAccessFile\00", align 16
@.tmr.475 = private unnamed_addr constant [15 x i8] c"java/io/Reader\00", align 1
@.tmr.476 = private unnamed_addr constant [15 x i8] c"java/io/Writer\00", align 1
@.tmr.477 = private unnamed_addr constant [15 x i8] c"java/util/List\00", align 1
@.tmr.478 = private unnamed_addr constant [29 x i8] c"java/util/AbstractCollection\00", align 16
@.tmr.479 = private unnamed_addr constant [22 x i8] c"java/util/AbstractSet\00", align 16
@.tmr.480 = private unnamed_addr constant [21 x i8] c"java/util/Comparator\00", align 16
@.tmr.481 = private unnamed_addr constant [22 x i8] c"java/util/Enumeration\00", align 16
@.tmr.482 = private unnamed_addr constant [19 x i8] c"java/util/Iterator\00", align 16
@.tmr.483 = private unnamed_addr constant [23 x i8] c"java/util/ListIterator\00", align 16
@.tmr.484 = private unnamed_addr constant [30 x i8] c"java/util/SequencedCollection\00", align 16
@.tmr.485 = private unnamed_addr constant [14 x i8] c"java/util/Set\00", align 1
@.tmr.486 = private unnamed_addr constant [22 x i8] c"java/util/Spliterator\00", align 16
@.tmr.487 = private unnamed_addr constant [17 x i8] c"java/util/Locale\00", align 16
@.tmr.488 = private unnamed_addr constant [17 x i8] c"java/util/Random\00", align 16
@.tmr.489 = private unnamed_addr constant [28 x i8] c"java/util/function/Consumer\00", align 16
@.tmr.490 = private unnamed_addr constant [28 x i8] c"java/util/function/Function\00", align 16
@.tmr.491 = private unnamed_addr constant [31 x i8] c"java/util/function/IntConsumer\00", align 16
@.tmr.492 = private unnamed_addr constant [31 x i8] c"java/util/function/IntFunction\00", align 16
@.tmr.493 = private unnamed_addr constant [29 x i8] c"java/util/function/Predicate\00", align 16
@.tmr.494 = private unnamed_addr constant [36 x i8] c"java/util/function/ToDoubleFunction\00", align 16
@.tmr.495 = private unnamed_addr constant [33 x i8] c"java/util/function/ToIntFunction\00", align 16
@.tmr.496 = private unnamed_addr constant [34 x i8] c"java/util/function/ToLongFunction\00", align 16
@.tmr.497 = private unnamed_addr constant [33 x i8] c"java/util/function/UnaryOperator\00", align 16
@.tmr.498 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/Executor\00", align 16
@.tmr.499 = private unnamed_addr constant [28 x i8] c"java/util/concurrent/Future\00", align 16
@.tmr.500 = private unnamed_addr constant [34 x i8] c"java/util/concurrent/Future$State\00", align 16
@.tmr.501 = private unnamed_addr constant [30 x i8] c"java/util/concurrent/TimeUnit\00", align 16
@.tmr.502 = private unnamed_addr constant [18 x i8] c"java/lang/Boolean\00", align 16
@.tmr.503 = private unnamed_addr constant [15 x i8] c"java/lang/Byte\00", align 1
@.tmr.504 = private unnamed_addr constant [20 x i8] c"java/lang/Character\00", align 16
@.tmr.505 = private unnamed_addr constant [16 x i8] c"java/lang/Class\00", align 16
@.tmr.506 = private unnamed_addr constant [33 x i8] c"java/lang/ClassNotFoundException\00", align 16
@.tmr.507 = private unnamed_addr constant [17 x i8] c"java/lang/Double\00", align 16
@.tmr.508 = private unnamed_addr constant [20 x i8] c"java/lang/Exception\00", align 16
@.tmr.509 = private unnamed_addr constant [16 x i8] c"java/lang/Float\00", align 16
@.tmr.510 = private unnamed_addr constant [23 x i8] c"java/lang/CharSequence\00", align 16
@.tmr.511 = private unnamed_addr constant [18 x i8] c"java/lang/Integer\00", align 16
@.tmr.512 = private unnamed_addr constant [15 x i8] c"java/lang/Long\00", align 1
@.tmr.513 = private unnamed_addr constant [17 x i8] c"java/lang/Object\00", align 16
@.tmr.514 = private unnamed_addr constant [24 x i8] c"mono/java/lang/Runnable\00", align 16
@.tmr.515 = private unnamed_addr constant [27 x i8] c"java/lang/RuntimeException\00", align 16
@.tmr.516 = private unnamed_addr constant [16 x i8] c"java/lang/Short\00", align 16
@.tmr.517 = private unnamed_addr constant [17 x i8] c"java/lang/String\00", align 16
@.tmr.518 = private unnamed_addr constant [24 x i8] c"java/lang/StringBuilder\00", align 16
@.tmr.519 = private unnamed_addr constant [17 x i8] c"java/lang/Thread\00", align 16
@.tmr.520 = private unnamed_addr constant [35 x i8] c"mono/java/lang/RunnableImplementor\00", align 16
@.tmr.521 = private unnamed_addr constant [20 x i8] c"java/lang/Throwable\00", align 16
@.tmr.522 = private unnamed_addr constant [32 x i8] c"java/lang/AbstractStringBuilder\00", align 16
@.tmr.523 = private unnamed_addr constant [29 x i8] c"java/lang/ClassCastException\00", align 16
@.tmr.524 = private unnamed_addr constant [22 x i8] c"java/lang/ClassLoader\00", align 16
@.tmr.525 = private unnamed_addr constant [15 x i8] c"java/lang/Enum\00", align 1
@.tmr.526 = private unnamed_addr constant [16 x i8] c"java/lang/Error\00", align 16
@.tmr.527 = private unnamed_addr constant [21 x i8] c"java/lang/Appendable\00", align 16
@.tmr.528 = private unnamed_addr constant [24 x i8] c"java/lang/AutoCloseable\00", align 16
@.tmr.529 = private unnamed_addr constant [19 x i8] c"java/lang/Iterable\00", align 16
@.tmr.530 = private unnamed_addr constant [35 x i8] c"java/lang/IllegalArgumentException\00", align 16
@.tmr.531 = private unnamed_addr constant [32 x i8] c"java/lang/IllegalStateException\00", align 16
@.tmr.532 = private unnamed_addr constant [36 x i8] c"java/lang/IndexOutOfBoundsException\00", align 16
@.tmr.533 = private unnamed_addr constant [19 x i8] c"java/lang/Runnable\00", align 16
@.tmr.534 = private unnamed_addr constant [23 x i8] c"java/lang/LinkageError\00", align 16
@.tmr.535 = private unnamed_addr constant [31 x i8] c"java/lang/NoClassDefFoundError\00", align 16
@.tmr.536 = private unnamed_addr constant [31 x i8] c"java/lang/NullPointerException\00", align 16
@.tmr.537 = private unnamed_addr constant [17 x i8] c"java/lang/Number\00", align 16
@.tmr.538 = private unnamed_addr constant [39 x i8] c"java/lang/ReflectiveOperationException\00", align 16
@.tmr.539 = private unnamed_addr constant [28 x i8] c"java/lang/SecurityException\00", align 16
@.tmr.540 = private unnamed_addr constant [28 x i8] c"java/lang/StackTraceElement\00", align 16
@.tmr.541 = private unnamed_addr constant [40 x i8] c"java/lang/UnsupportedOperationException\00", align 16
@.tmr.542 = private unnamed_addr constant [15 x i8] c"java/lang/Void\00", align 1
@.tmr.543 = private unnamed_addr constant [32 x i8] c"java/lang/annotation/Annotation\00", align 16
@.tmr.544 = private unnamed_addr constant [25 x i8] c"mono/android/TypeManager\00", align 16
@.tmr.545 = private unnamed_addr constant [34 x i8] c"androidx/activity/BackEventCompat\00", align 16
@.tmr.546 = private unnamed_addr constant [36 x i8] c"androidx/activity/ComponentActivity\00", align 16
@.tmr.547 = private unnamed_addr constant [34 x i8] c"androidx/activity/ComponentDialog\00", align 16
@.tmr.548 = private unnamed_addr constant [37 x i8] c"androidx/activity/FullyDrawnReporter\00", align 16
@.tmr.549 = private unnamed_addr constant [40 x i8] c"androidx/activity/OnBackPressedCallback\00", align 16
@.tmr.550 = private unnamed_addr constant [42 x i8] c"androidx/activity/OnBackPressedDispatcher\00", align 16
@.tmr.551 = private unnamed_addr constant [48 x i8] c"androidx/activity/result/ActivityResultLauncher\00", align 16
@.tmr.552 = private unnamed_addr constant [48 x i8] c"androidx/activity/result/ActivityResultRegistry\00", align 16
@.tmr.553 = private unnamed_addr constant [48 x i8] c"androidx/activity/result/ActivityResultCallback\00", align 16
@.tmr.554 = private unnamed_addr constant [48 x i8] c"androidx/activity/result/PickVisualMediaRequest\00", align 16
@.tmr.555 = private unnamed_addr constant [57 x i8] c"androidx/activity/result/contract/ActivityResultContract\00", align 16
@.tmr.556 = private unnamed_addr constant [75 x i8] c"androidx/activity/result/contract/ActivityResultContract$SynchronousResult\00", align 16
@.tmr.557 = private unnamed_addr constant [58 x i8] c"androidx/activity/result/contract/ActivityResultContracts\00", align 16
@.tmr.558 = private unnamed_addr constant [82 x i8] c"androidx/activity/result/contract/ActivityResultContracts$PickMultipleVisualMedia\00", align 16
@.tmr.559 = private unnamed_addr constant [74 x i8] c"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia\00", align 16
@.tmr.560 = private unnamed_addr constant [85 x i8] c"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$DefaultTab\00", align 16
@.tmr.561 = private unnamed_addr constant [90 x i8] c"androidx/activity/result/contract/ActivityResultContracts$PickVisualMedia$VisualMediaType\00", align 16
@.tmr.562 = private unnamed_addr constant [58 x i8] c"androidx/activity/contextaware/OnContextAvailableListener\00", align 16
@.tmr.563 = private unnamed_addr constant [74 x i8] c"mono/androidx/activity/contextaware/OnContextAvailableListenerImplementor\00", align 16
@.tmr.564 = private unnamed_addr constant [47 x i8] c"androidx/navigation/fragment/FragmentNavigator\00", align 16
@.tmr.565 = private unnamed_addr constant [59 x i8] c"androidx/navigation/fragment/FragmentNavigator$Destination\00", align 16
@.tmr.566 = private unnamed_addr constant [45 x i8] c"androidx/navigation/fragment/NavHostFragment\00", align 16
@.tmr.567 = private unnamed_addr constant [34 x i8] c"androidx/navigation/NavDirections\00", align 16
@.tmr.568 = private unnamed_addr constant [30 x i8] c"androidx/navigation/NavAction\00", align 16
@.tmr.569 = private unnamed_addr constant [32 x i8] c"androidx/navigation/NavArgument\00", align 16
@.tmr.570 = private unnamed_addr constant [38 x i8] c"androidx/navigation/NavBackStackEntry\00", align 16
@.tmr.571 = private unnamed_addr constant [32 x i8] c"androidx/navigation/NavDeepLink\00", align 16
@.tmr.572 = private unnamed_addr constant [39 x i8] c"androidx/navigation/NavDeepLinkRequest\00", align 16
@.tmr.573 = private unnamed_addr constant [35 x i8] c"androidx/navigation/NavDestination\00", align 16
@.tmr.574 = private unnamed_addr constant [49 x i8] c"androidx/navigation/NavDestination$DeepLinkMatch\00", align 16
@.tmr.575 = private unnamed_addr constant [29 x i8] c"androidx/navigation/NavGraph\00", align 16
@.tmr.576 = private unnamed_addr constant [38 x i8] c"androidx/navigation/NavGraphNavigator\00", align 16
@.tmr.577 = private unnamed_addr constant [30 x i8] c"androidx/navigation/Navigator\00", align 16
@.tmr.578 = private unnamed_addr constant [37 x i8] c"androidx/navigation/Navigator$Extras\00", align 16
@.tmr.579 = private unnamed_addr constant [38 x i8] c"androidx/navigation/NavigatorProvider\00", align 16
@.tmr.580 = private unnamed_addr constant [35 x i8] c"androidx/navigation/NavigatorState\00", align 16
@.tmr.581 = private unnamed_addr constant [31 x i8] c"androidx/navigation/NavOptions\00", align 16
@.tmr.582 = private unnamed_addr constant [28 x i8] c"androidx/navigation/NavType\00", align 16
@.tmr.583 = private unnamed_addr constant [40 x i8] c"androidx/navigation/internal/NavContext\00", align 16
@.tmr.584 = private unnamed_addr constant [54 x i8] c"androidx/swiperefreshlayout/widget/SwipeRefreshLayout\00", align 16
@.tmr.585 = private unnamed_addr constant [78 x i8] c"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback\00", align 16
@.tmr.586 = private unnamed_addr constant [72 x i8] c"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener\00", align 16
@.tmr.587 = private unnamed_addr constant [88 x i8] c"mono/androidx/swiperefreshlayout/widget/SwipeRefreshLayout_OnRefreshListenerImplementor\00", align 16
@.tmr.588 = private unnamed_addr constant [43 x i8] c"androidx/navigation/ui/AppBarConfiguration\00", align 16
@.tmr.589 = private unnamed_addr constant [51 x i8] c"androidx/navigation/ui/AppBarConfiguration$Builder\00", align 16
@.tmr.590 = private unnamed_addr constant [64 x i8] c"androidx/navigation/ui/AppBarConfiguration$OnNavigateUpListener\00", align 16
@.tmr.591 = private unnamed_addr constant [36 x i8] c"androidx/navigation/ui/NavigationUI\00", align 16
@.tmr.592 = private unnamed_addr constant [44 x i8] c"androidx/cursoradapter/widget/CursorAdapter\00", align 16
@.tmr.593 = private unnamed_addr constant [39 x i8] c"androidx/lifecycle/ViewModelStoreOwner\00", align 16
@.tmr.594 = private unnamed_addr constant [29 x i8] c"androidx/lifecycle/ViewModel\00", align 16
@.tmr.595 = private unnamed_addr constant [37 x i8] c"androidx/lifecycle/ViewModelProvider\00", align 16
@.tmr.596 = private unnamed_addr constant [55 x i8] c"androidx/lifecycle/ViewModelProvider$Factory$Companion\00", align 16
@.tmr.597 = private unnamed_addr constant [45 x i8] c"androidx/lifecycle/ViewModelProvider$Factory\00", align 16
@.tmr.598 = private unnamed_addr constant [34 x i8] c"androidx/lifecycle/ViewModelStore\00", align 16
@.tmr.599 = private unnamed_addr constant [44 x i8] c"androidx/lifecycle/viewmodel/CreationExtras\00", align 16
@.tmr.600 = private unnamed_addr constant [48 x i8] c"androidx/lifecycle/viewmodel/CreationExtras$Key\00", align 16
@.tmr.601 = private unnamed_addr constant [50 x i8] c"androidx/lifecycle/viewmodel/ViewModelInitializer\00", align 16
@.tmr.602 = private unnamed_addr constant [34 x i8] c"androidx/cardview/widget/CardView\00", align 16
@.tmr.603 = private unnamed_addr constant [53 x i8] c"androidx/constraintlayout/widget/ConstraintAttribute\00", align 16
@.tmr.604 = private unnamed_addr constant [67 x i8] c"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType\00", align 16
@.tmr.605 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/widget/ConstraintHelper\00", align 16
@.tmr.606 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/widget/ConstraintLayout\00", align 16
@.tmr.607 = private unnamed_addr constant [63 x i8] c"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams\00", align 16
@.tmr.608 = private unnamed_addr constant [64 x i8] c"androidx/constraintlayout/widget/ConstraintLayout$ValueModifier\00", align 16
@.tmr.609 = private unnamed_addr constant [56 x i8] c"androidx/constraintlayout/widget/ConstraintLayoutStates\00", align 16
@.tmr.610 = private unnamed_addr constant [45 x i8] c"androidx/constraintlayout/widget/Constraints\00", align 16
@.tmr.611 = private unnamed_addr constant [60 x i8] c"androidx/constraintlayout/widget/ConstraintsChangedListener\00", align 16
@.tmr.612 = private unnamed_addr constant [47 x i8] c"androidx/constraintlayout/widget/ConstraintSet\00", align 16
@.tmr.613 = private unnamed_addr constant [58 x i8] c"androidx/constraintlayout/widget/ConstraintSet$Constraint\00", align 16
@.tmr.614 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/widget/ConstraintSet$Layout\00", align 16
@.tmr.615 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/widget/ConstraintSet$Motion\00", align 16
@.tmr.616 = private unnamed_addr constant [59 x i8] c"androidx/constraintlayout/widget/ConstraintSet$PropertySet\00", align 16
@.tmr.617 = private unnamed_addr constant [57 x i8] c"androidx/constraintlayout/widget/ConstraintSet$Transform\00", align 16
@.tmr.618 = private unnamed_addr constant [46 x i8] c"androidx/constraintlayout/widget/SharedValues\00", align 16
@.tmr.619 = private unnamed_addr constant [67 x i8] c"androidx/constraintlayout/widget/SharedValues$SharedValuesListener\00", align 16
@.tmr.620 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/motion/utils/ViewSpline\00", align 16
@.tmr.621 = private unnamed_addr constant [49 x i8] c"androidx/constraintlayout/motion/utils/ViewState\00", align 16
@.tmr.622 = private unnamed_addr constant [53 x i8] c"androidx/constraintlayout/motion/widget/MotionLayout\00", align 16
@.tmr.623 = private unnamed_addr constant [67 x i8] c"androidx/constraintlayout/motion/widget/MotionLayout$MotionTracker\00", align 16
@.tmr.624 = private unnamed_addr constant [72 x i8] c"androidx/constraintlayout/motion/widget/MotionLayout$TransitionListener\00", align 16
@.tmr.625 = private unnamed_addr constant [88 x i8] c"mono/androidx/constraintlayout/motion/widget/MotionLayout_TransitionListenerImplementor\00", align 16
@.tmr.626 = private unnamed_addr constant [51 x i8] c"androidx/constraintlayout/motion/widget/DesignTool\00", align 16
@.tmr.627 = private unnamed_addr constant [44 x i8] c"androidx/constraintlayout/motion/widget/Key\00", align 16
@.tmr.628 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/motion/widget/KeyFrames\00", align 16
@.tmr.629 = private unnamed_addr constant [57 x i8] c"androidx/constraintlayout/motion/widget/MotionController\00", align 16
@.tmr.630 = private unnamed_addr constant [52 x i8] c"androidx/constraintlayout/motion/widget/MotionScene\00", align 16
@.tmr.631 = private unnamed_addr constant [63 x i8] c"androidx/constraintlayout/motion/widget/MotionScene$Transition\00", align 16
@.tmr.632 = private unnamed_addr constant [81 x i8] c"androidx/constraintlayout/motion/widget/MotionScene$Transition$TransitionOnClick\00", align 16
@.tmr.633 = private unnamed_addr constant [48 x i8] c"androidx/constraintlayout/motion/widget/OnSwipe\00", align 16
@.tmr.634 = private unnamed_addr constant [43 x i8] c"crc643f2b18b2570eaa5a/PlatformGraphicsView\00", align 16
@.tmr.635 = private unnamed_addr constant [59 x i8] c"crc6468b6408a11370c2f/WebAuthenticatorIntermediateActivity\00", align 16
@.tmr.636 = private unnamed_addr constant [39 x i8] c"microsoft/maui/essentials/fileProvider\00", align 16
@.tmr.637 = private unnamed_addr constant [52 x i8] c"crc64e53d2f592022988e/ConnectivityBroadcastReceiver\00", align 16
@.tmr.638 = private unnamed_addr constant [47 x i8] c"crc64ba438d8f48cf7e75/ActivityResultCallback_1\00", align 16
@.tmr.639 = private unnamed_addr constant [55 x i8] c"crc64ba438d8f48cf7e75/ActivityLifecycleContextListener\00", align 16
@.tmr.640 = private unnamed_addr constant [43 x i8] c"crc64ba438d8f48cf7e75/IntermediateActivity\00", align 16
@.tmr.641 = private unnamed_addr constant [59 x i8] c"crc640a8d9a12ddbf2cf2/DeviceDisplayImplementation_Listener\00", align 16
@.tmr.642 = private unnamed_addr constant [47 x i8] c"crc640a8d9a12ddbf2cf2/BatteryBroadcastReceiver\00", align 16
@.tmr.643 = private unnamed_addr constant [51 x i8] c"crc640a8d9a12ddbf2cf2/EnergySaverBroadcastReceiver\00", align 16
@.tmr.644 = private unnamed_addr constant [31 x i8] c"androidx/loader/content/Loader\00", align 16
@.tmr.645 = private unnamed_addr constant [54 x i8] c"androidx/loader/content/Loader$OnLoadCanceledListener\00", align 16
@.tmr.646 = private unnamed_addr constant [54 x i8] c"androidx/loader/content/Loader$OnLoadCompleteListener\00", align 16
@.tmr.647 = private unnamed_addr constant [34 x i8] c"androidx/loader/app/LoaderManager\00", align 16
@.tmr.648 = private unnamed_addr constant [50 x i8] c"androidx/loader/app/LoaderManager$LoaderCallbacks\00", align 16
@.tmr.649 = private unnamed_addr constant [28 x i8] c"androidx/lifecycle/Observer\00", align 16
@.tmr.650 = private unnamed_addr constant [28 x i8] c"androidx/lifecycle/LiveData\00", align 16
@.tmr.651 = private unnamed_addr constant [35 x i8] c"androidx/lifecycle/MutableLiveData\00", align 16
@.tmr.652 = private unnamed_addr constant [34 x i8] c"androidx/navigation/NavController\00", align 16
@.tmr.653 = private unnamed_addr constant [63 x i8] c"androidx/navigation/NavController$OnDestinationChangedListener\00", align 16
@.tmr.654 = private unnamed_addr constant [79 x i8] c"mono/androidx/navigation/NavController_OnDestinationChangedListenerImplementor\00", align 16
@.tmr.655 = private unnamed_addr constant [39 x i8] c"androidx/navigation/NavDeepLinkBuilder\00", align 16
@.tmr.656 = private unnamed_addr constant [38 x i8] c"androidx/navigation/NavHostController\00", align 16
@.tmr.657 = private unnamed_addr constant [32 x i8] c"androidx/navigation/NavInflater\00", align 16
@.tmr.658 = private unnamed_addr constant [36 x i8] c"androidx/customview/widget/Openable\00", align 16
@.tmr.659 = private unnamed_addr constant [35 x i8] c"crc6411dcdb7368f69a57/MainActivity\00", align 16
@.tmr.660 = private unnamed_addr constant [38 x i8] c"crc6411dcdb7368f69a57/MainApplication\00", align 16
@.tmr.661 = private unnamed_addr constant [28 x i8] c"androidx/core/util/Consumer\00", align 16
@.tmr.662 = private unnamed_addr constant [29 x i8] c"androidx/core/util/Predicate\00", align 16
@.tmr.663 = private unnamed_addr constant [24 x i8] c"androidx/core/util/Pair\00", align 16
@.tmr.664 = private unnamed_addr constant [34 x i8] c"androidx/core/os/LocaleListCompat\00", align 16
@.tmr.665 = private unnamed_addr constant [44 x i8] c"androidx/core/internal/view/SupportMenuItem\00", align 16
@.tmr.666 = private unnamed_addr constant [34 x i8] c"androidx/core/graphics/ColorUtils\00", align 16
@.tmr.667 = private unnamed_addr constant [30 x i8] c"androidx/core/graphics/Insets\00", align 16
@.tmr.668 = private unnamed_addr constant [47 x i8] c"androidx/core/graphics/drawable/DrawableCompat\00", align 16
@.tmr.669 = private unnamed_addr constant [36 x i8] c"androidx/core/content/ContextCompat\00", align 16
@.tmr.670 = private unnamed_addr constant [35 x i8] c"androidx/core/content/FileProvider\00", align 16
@.tmr.671 = private unnamed_addr constant [43 x i8] c"androidx/core/content/pm/PackageInfoCompat\00", align 16
@.tmr.672 = private unnamed_addr constant [40 x i8] c"androidx/core/app/ActivityOptionsCompat\00", align 16
@.tmr.673 = private unnamed_addr constant [36 x i8] c"androidx/core/app/ComponentActivity\00", align 16
@.tmr.674 = private unnamed_addr constant [46 x i8] c"androidx/core/app/ComponentActivity$ExtraData\00", align 16
@.tmr.675 = private unnamed_addr constant [40 x i8] c"androidx/core/app/SharedElementCallback\00", align 16
@.tmr.676 = private unnamed_addr constant [70 x i8] c"androidx/core/app/SharedElementCallback$OnSharedElementsReadyListener\00", align 16
@.tmr.677 = private unnamed_addr constant [35 x i8] c"androidx/core/app/TaskStackBuilder\00", align 16
@.tmr.678 = private unnamed_addr constant [38 x i8] c"androidx/core/widget/NestedScrollView\00", align 16
@.tmr.679 = private unnamed_addr constant [61 x i8] c"androidx/core/widget/NestedScrollView$OnScrollChangeListener\00", align 16
@.tmr.680 = private unnamed_addr constant [77 x i8] c"mono/androidx/core/widget/NestedScrollView_OnScrollChangeListenerImplementor\00", align 16
@.tmr.681 = private unnamed_addr constant [42 x i8] c"androidx/core/widget/CompoundButtonCompat\00", align 16
@.tmr.682 = private unnamed_addr constant [36 x i8] c"androidx/core/widget/TextViewCompat\00", align 16
@.tmr.683 = private unnamed_addr constant [47 x i8] c"androidx/core/view/AccessibilityDelegateCompat\00", align 16
@.tmr.684 = private unnamed_addr constant [34 x i8] c"androidx/core/view/ActionProvider\00", align 16
@.tmr.685 = private unnamed_addr constant [58 x i8] c"androidx/core/view/ActionProvider$SubUiVisibilityListener\00", align 16
@.tmr.686 = private unnamed_addr constant [74 x i8] c"mono/androidx/core/view/ActionProvider_SubUiVisibilityListenerImplementor\00", align 16
@.tmr.687 = private unnamed_addr constant [53 x i8] c"androidx/core/view/ActionProvider$VisibilityListener\00", align 16
@.tmr.688 = private unnamed_addr constant [69 x i8] c"mono/androidx/core/view/ActionProvider_VisibilityListenerImplementor\00", align 16
@.tmr.689 = private unnamed_addr constant [37 x i8] c"androidx/core/view/ContentInfoCompat\00", align 16
@.tmr.690 = private unnamed_addr constant [39 x i8] c"androidx/core/view/DisplayCutoutCompat\00", align 16
@.tmr.691 = private unnamed_addr constant [32 x i8] c"androidx/core/view/MenuProvider\00", align 16
@.tmr.692 = private unnamed_addr constant [47 x i8] c"androidx/core/view/OnApplyWindowInsetsListener\00", align 16
@.tmr.693 = private unnamed_addr constant [44 x i8] c"androidx/core/view/OnReceiveContentListener\00", align 16
@.tmr.694 = private unnamed_addr constant [33 x i8] c"androidx/core/view/ScrollingView\00", align 16
@.tmr.695 = private unnamed_addr constant [48 x i8] c"androidx/core/view/ViewPropertyAnimatorListener\00", align 16
@.tmr.696 = private unnamed_addr constant [54 x i8] c"androidx/core/view/ViewPropertyAnimatorUpdateListener\00", align 16
@.tmr.697 = private unnamed_addr constant [62 x i8] c"androidx/core/view/WindowInsetsAnimationControlListenerCompat\00", align 16
@.tmr.698 = private unnamed_addr constant [34 x i8] c"androidx/core/view/MenuItemCompat\00", align 16
@.tmr.699 = private unnamed_addr constant [57 x i8] c"androidx/core/view/MenuItemCompat$OnActionExpandListener\00", align 16
@.tmr.700 = private unnamed_addr constant [37 x i8] c"androidx/core/view/PointerIconCompat\00", align 16
@.tmr.701 = private unnamed_addr constant [46 x i8] c"androidx/core/view/ScaleGestureDetectorCompat\00", align 16
@.tmr.702 = private unnamed_addr constant [30 x i8] c"androidx/core/view/ViewCompat\00", align 16
@.tmr.703 = private unnamed_addr constant [64 x i8] c"androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat\00", align 16
@.tmr.704 = private unnamed_addr constant [35 x i8] c"androidx/core/view/ViewGroupCompat\00", align 16
@.tmr.705 = private unnamed_addr constant [46 x i8] c"androidx/core/view/ViewPropertyAnimatorCompat\00", align 16
@.tmr.706 = private unnamed_addr constant [39 x i8] c"androidx/core/view/ViewStructureCompat\00", align 16
@.tmr.707 = private unnamed_addr constant [32 x i8] c"androidx/core/view/WindowCompat\00", align 16
@.tmr.708 = private unnamed_addr constant [47 x i8] c"androidx/core/view/WindowInsetsAnimationCompat\00", align 16
@.tmr.709 = private unnamed_addr constant [60 x i8] c"androidx/core/view/WindowInsetsAnimationCompat$BoundsCompat\00", align 16
@.tmr.710 = private unnamed_addr constant [56 x i8] c"androidx/core/view/WindowInsetsAnimationCompat$Callback\00", align 16
@.tmr.711 = private unnamed_addr constant [57 x i8] c"androidx/core/view/WindowInsetsAnimationControllerCompat\00", align 16
@.tmr.712 = private unnamed_addr constant [38 x i8] c"androidx/core/view/WindowInsetsCompat\00", align 16
@.tmr.713 = private unnamed_addr constant [46 x i8] c"androidx/core/view/WindowInsetsCompat$Builder\00", align 16
@.tmr.714 = private unnamed_addr constant [43 x i8] c"androidx/core/view/WindowInsetsCompat$Type\00", align 16
@.tmr.715 = private unnamed_addr constant [48 x i8] c"androidx/core/view/WindowInsetsControllerCompat\00", align 16
@.tmr.716 = private unnamed_addr constant [84 x i8] c"androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener\00", align 16
@.tmr.717 = private unnamed_addr constant [100 x i8] c"mono/androidx/core/view/WindowInsetsControllerCompat_OnControllableInsetsChangedListenerImplementor\00", align 16
@.tmr.718 = private unnamed_addr constant [62 x i8] c"androidx/core/view/contentcapture/ContentCaptureSessionCompat\00", align 16
@.tmr.719 = private unnamed_addr constant [45 x i8] c"androidx/core/view/autofill/AutofillIdCompat\00", align 16
@.tmr.720 = private unnamed_addr constant [61 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat\00", align 16
@.tmr.721 = private unnamed_addr constant [87 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat\00", align 16
@.tmr.722 = private unnamed_addr constant [82 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat\00", align 16
@.tmr.723 = private unnamed_addr constant [86 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat\00", align 16
@.tmr.724 = private unnamed_addr constant [77 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$RangeInfoCompat\00", align 16
@.tmr.725 = private unnamed_addr constant [85 x i8] c"androidx/core/view/accessibility/AccessibilityNodeInfoCompat$TouchDelegateInfoCompat\00", align 16
@.tmr.726 = private unnamed_addr constant [65 x i8] c"androidx/core/view/accessibility/AccessibilityNodeProviderCompat\00", align 16
@.tmr.727 = private unnamed_addr constant [63 x i8] c"androidx/core/view/accessibility/AccessibilityWindowInfoCompat\00", align 16
@.tmr.728 = private unnamed_addr constant [75 x i8] c"androidx/core/view/accessibility/AccessibilityViewCommand$CommandArguments\00", align 16
@.tmr.729 = private unnamed_addr constant [58 x i8] c"androidx/core/view/accessibility/AccessibilityViewCommand\00", align 16
@.tmr.730 = private unnamed_addr constant [41 x i8] c"androidx/core/text/PrecomputedTextCompat\00", align 16
@.tmr.731 = private unnamed_addr constant [48 x i8] c"androidx/core/text/PrecomputedTextCompat$Params\00", align 16
@.tmr.732 = private unnamed_addr constant [58 x i8] c"crc64eaf685e082aef0e5/SKGLViewHandler_MauiSKGLTextureView\00", align 16
@.tmr.733 = private unnamed_addr constant [57 x i8] c"androidx/appcompat/graphics/drawable/DrawerArrowDrawable\00", align 16
@.tmr.734 = private unnamed_addr constant [34 x i8] c"androidx/appcompat/widget/Toolbar\00", align 16
@.tmr.735 = private unnamed_addr constant [67 x i8] c"androidx/appcompat/widget/Toolbar_NavigationOnClickEventDispatcher\00", align 16
@.tmr.736 = private unnamed_addr constant [47 x i8] c"androidx/appcompat/widget/Toolbar$LayoutParams\00", align 16
@.tmr.737 = private unnamed_addr constant [58 x i8] c"androidx/appcompat/widget/Toolbar$OnMenuItemClickListener\00", align 16
@.tmr.738 = private unnamed_addr constant [74 x i8] c"mono/androidx/appcompat/widget/Toolbar_OnMenuItemClickListenerImplementor\00", align 16
@.tmr.739 = private unnamed_addr constant [56 x i8] c"androidx/appcompat/widget/AppCompatAutoCompleteTextView\00", align 16
@.tmr.740 = private unnamed_addr constant [42 x i8] c"androidx/appcompat/widget/AppCompatButton\00", align 16
@.tmr.741 = private unnamed_addr constant [44 x i8] c"androidx/appcompat/widget/AppCompatCheckBox\00", align 16
@.tmr.742 = private unnamed_addr constant [44 x i8] c"androidx/appcompat/widget/AppCompatEditText\00", align 16
@.tmr.743 = private unnamed_addr constant [47 x i8] c"androidx/appcompat/widget/AppCompatImageButton\00", align 16
@.tmr.744 = private unnamed_addr constant [45 x i8] c"androidx/appcompat/widget/AppCompatImageView\00", align 16
@.tmr.745 = private unnamed_addr constant [47 x i8] c"androidx/appcompat/widget/AppCompatRadioButton\00", align 16
@.tmr.746 = private unnamed_addr constant [44 x i8] c"androidx/appcompat/widget/AppCompatTextView\00", align 16
@.tmr.747 = private unnamed_addr constant [39 x i8] c"androidx/appcompat/widget/DecorToolbar\00", align 16
@.tmr.748 = private unnamed_addr constant [45 x i8] c"androidx/appcompat/widget/LinearLayoutCompat\00", align 16
@.tmr.749 = private unnamed_addr constant [58 x i8] c"androidx/appcompat/widget/LinearLayoutCompat$LayoutParams\00", align 16
@.tmr.750 = private unnamed_addr constant [52 x i8] c"androidx/appcompat/widget/ScrollingTabContainerView\00", align 16
@.tmr.751 = private unnamed_addr constant [75 x i8] c"androidx/appcompat/widget/ScrollingTabContainerView$VisibilityAnimListener\00", align 16
@.tmr.752 = private unnamed_addr constant [37 x i8] c"androidx/appcompat/widget/SearchView\00", align 16
@.tmr.753 = private unnamed_addr constant [53 x i8] c"androidx/appcompat/widget/SearchView$OnCloseListener\00", align 16
@.tmr.754 = private unnamed_addr constant [69 x i8] c"mono/androidx/appcompat/widget/SearchView_OnCloseListenerImplementor\00", align 16
@.tmr.755 = private unnamed_addr constant [57 x i8] c"androidx/appcompat/widget/SearchView$OnQueryTextListener\00", align 16
@.tmr.756 = private unnamed_addr constant [73 x i8] c"mono/androidx/appcompat/widget/SearchView_OnQueryTextListenerImplementor\00", align 16
@.tmr.757 = private unnamed_addr constant [58 x i8] c"androidx/appcompat/widget/SearchView$OnSuggestionListener\00", align 16
@.tmr.758 = private unnamed_addr constant [74 x i8] c"mono/androidx/appcompat/widget/SearchView_OnSuggestionListenerImplementor\00", align 16
@.tmr.759 = private unnamed_addr constant [39 x i8] c"androidx/appcompat/widget/SwitchCompat\00", align 16
@.tmr.760 = private unnamed_addr constant [40 x i8] c"androidx/appcompat/widget/TooltipCompat\00", align 16
@.tmr.761 = private unnamed_addr constant [35 x i8] c"androidx/appcompat/app/AlertDialog\00", align 16
@.tmr.762 = private unnamed_addr constant [43 x i8] c"androidx/appcompat/app/AlertDialog$Builder\00", align 16
@.tmr.763 = private unnamed_addr constant [78 x i8] c"androidx/appcompat/app/AlertDialog_IDialogInterfaceOnClickListenerImplementor\00", align 16
@.tmr.764 = private unnamed_addr constant [79 x i8] c"androidx/appcompat/app/AlertDialog_IDialogInterfaceOnCancelListenerImplementor\00", align 16
@.tmr.765 = private unnamed_addr constant [89 x i8] c"androidx/appcompat/app/AlertDialog_IDialogInterfaceOnMultiChoiceClickListenerImplementor\00", align 16
@.tmr.766 = private unnamed_addr constant [33 x i8] c"androidx/appcompat/app/ActionBar\00", align 16
@.tmr.767 = private unnamed_addr constant [46 x i8] c"androidx/appcompat/app/ActionBar$LayoutParams\00", align 16
@.tmr.768 = private unnamed_addr constant [58 x i8] c"androidx/appcompat/app/ActionBar$OnMenuVisibilityListener\00", align 16
@.tmr.769 = private unnamed_addr constant [74 x i8] c"mono/androidx/appcompat/app/ActionBar_OnMenuVisibilityListenerImplementor\00", align 16
@.tmr.770 = private unnamed_addr constant [54 x i8] c"androidx/appcompat/app/ActionBar$OnNavigationListener\00", align 16
@.tmr.771 = private unnamed_addr constant [37 x i8] c"androidx/appcompat/app/ActionBar$Tab\00", align 16
@.tmr.772 = private unnamed_addr constant [45 x i8] c"androidx/appcompat/app/ActionBar$TabListener\00", align 16
@.tmr.773 = private unnamed_addr constant [45 x i8] c"androidx/appcompat/app/ActionBarDrawerToggle\00", align 16
@.tmr.774 = private unnamed_addr constant [54 x i8] c"androidx/appcompat/app/ActionBarDrawerToggle$Delegate\00", align 16
@.tmr.775 = private unnamed_addr constant [41 x i8] c"androidx/appcompat/app/AppCompatActivity\00", align 16
@.tmr.776 = private unnamed_addr constant [41 x i8] c"androidx/appcompat/app/AppCompatDelegate\00", align 16
@.tmr.777 = private unnamed_addr constant [39 x i8] c"androidx/appcompat/app/AppCompatDialog\00", align 16
@.tmr.778 = private unnamed_addr constant [41 x i8] c"androidx/appcompat/app/AppCompatCallback\00", align 16
@.tmr.779 = private unnamed_addr constant [35 x i8] c"androidx/appcompat/view/ActionMode\00", align 16
@.tmr.780 = private unnamed_addr constant [44 x i8] c"androidx/appcompat/view/ActionMode$Callback\00", align 16
@.tmr.781 = private unnamed_addr constant [41 x i8] c"androidx/appcompat/view/menu/MenuBuilder\00", align 16
@.tmr.782 = private unnamed_addr constant [50 x i8] c"androidx/appcompat/view/menu/MenuBuilder$Callback\00", align 16
@.tmr.783 = private unnamed_addr constant [52 x i8] c"androidx/appcompat/view/menu/MenuPresenter$Callback\00", align 16
@.tmr.784 = private unnamed_addr constant [43 x i8] c"androidx/appcompat/view/menu/MenuPresenter\00", align 16
@.tmr.785 = private unnamed_addr constant [38 x i8] c"androidx/appcompat/view/menu/MenuView\00", align 16
@.tmr.786 = private unnamed_addr constant [42 x i8] c"androidx/appcompat/view/menu/MenuItemImpl\00", align 16
@.tmr.787 = private unnamed_addr constant [44 x i8] c"androidx/appcompat/view/menu/SubMenuBuilder\00", align 16
@.tmr.788 = private unnamed_addr constant [48 x i8] c"crc6488302ad6e9e4df1a/ImageLoaderResultCallback\00", align 16
@.tmr.789 = private unnamed_addr constant [42 x i8] c"crc6488302ad6e9e4df1a/ImageLoaderCallback\00", align 16
@.tmr.790 = private unnamed_addr constant [48 x i8] c"crc6488302ad6e9e4df1a/ImageLoaderCallbackBase_1\00", align 16
@.tmr.791 = private unnamed_addr constant [44 x i8] c"crc6488302ad6e9e4df1a/MauiAppCompatActivity\00", align 16
@.tmr.792 = private unnamed_addr constant [67 x i8] c"crc6488302ad6e9e4df1a/MauiAppCompatActivity_PredictiveBackCallback\00", align 16
@.tmr.793 = private unnamed_addr constant [38 x i8] c"crc6488302ad6e9e4df1a/MauiApplication\00", align 16
@.tmr.794 = private unnamed_addr constant [65 x i8] c"crc6488302ad6e9e4df1a/MauiApplication_ActivityLifecycleCallbacks\00", align 16
@.tmr.795 = private unnamed_addr constant [45 x i8] c"com/microsoft/maui/HybridJavaScriptInterface\00", align 16
@.tmr.796 = private unnamed_addr constant [39 x i8] c"com/microsoft/maui/ImageLoaderCallback\00", align 16
@.tmr.797 = private unnamed_addr constant [42 x i8] c"com/microsoft/maui/PlatformShadowDrawable\00", align 16
@.tmr.798 = private unnamed_addr constant [33 x i8] c"com/microsoft/maui/MauiViewGroup\00", align 16
@.tmr.799 = private unnamed_addr constant [45 x i8] c"com/microsoft/maui/PlatformAppCompatTextView\00", align 16
@.tmr.800 = private unnamed_addr constant [44 x i8] c"com/microsoft/maui/PlatformContentViewGroup\00", align 16
@.tmr.801 = private unnamed_addr constant [38 x i8] c"com/microsoft/maui/PlatformDispatcher\00", align 16
@.tmr.802 = private unnamed_addr constant [36 x i8] c"com/microsoft/maui/PlatformDrawable\00", align 16
@.tmr.803 = private unnamed_addr constant [41 x i8] c"com/microsoft/maui/PlatformDrawableStyle\00", align 16
@.tmr.804 = private unnamed_addr constant [36 x i8] c"com/microsoft/maui/PlatformFontSpan\00", align 16
@.tmr.805 = private unnamed_addr constant [35 x i8] c"com/microsoft/maui/PlatformInterop\00", align 16
@.tmr.806 = private unnamed_addr constant [42 x i8] c"com/microsoft/maui/PlatformLineHeightSpan\00", align 16
@.tmr.807 = private unnamed_addr constant [34 x i8] c"com/microsoft/maui/PlatformLogger\00", align 16
@.tmr.808 = private unnamed_addr constant [49 x i8] c"com/microsoft/maui/PlatformMauiAppCompatActivity\00", align 16
@.tmr.809 = private unnamed_addr constant [37 x i8] c"com/microsoft/maui/PlatformPaintType\00", align 16
@.tmr.810 = private unnamed_addr constant [37 x i8] c"com/microsoft/maui/PlatformViewGroup\00", align 16
@.tmr.811 = private unnamed_addr constant [39 x i8] c"com/microsoft/maui/PlatformWrapperView\00", align 16
@.tmr.812 = private unnamed_addr constant [57 x i8] c"crc6452ffdc5b34af3a0f/AccessibilityDelegateCompatWrapper\00", align 16
@.tmr.813 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/BorderDrawable\00", align 16
@.tmr.814 = private unnamed_addr constant [36 x i8] c"crc6452ffdc5b34af3a0f/ContainerView\00", align 16
@.tmr.815 = private unnamed_addr constant [39 x i8] c"crc6452ffdc5b34af3a0f/ContentViewGroup\00", align 16
@.tmr.816 = private unnamed_addr constant [58 x i8] c"crc6452ffdc5b34af3a0f/FragmentManagerExtensions_CallBacks\00", align 16
@.tmr.817 = private unnamed_addr constant [34 x i8] c"crc6452ffdc5b34af3a0f/ImageGetter\00", align 16
@.tmr.818 = private unnamed_addr constant [38 x i8] c"crc6452ffdc5b34af3a0f/LayoutViewGroup\00", align 16
@.tmr.819 = private unnamed_addr constant [49 x i8] c"crc6452ffdc5b34af3a0f/LocalizedDigitsKeyListener\00", align 16
@.tmr.820 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialDatePicker\00", align 16
@.tmr.821 = private unnamed_addr constant [43 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialEditText\00", align 16
@.tmr.822 = private unnamed_addr constant [50 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialTextInputLayout\00", align 16
@.tmr.823 = private unnamed_addr constant [41 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialPicker\00", align 16
@.tmr.824 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialPickerBase\00", align 16
@.tmr.825 = private unnamed_addr constant [43 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialTextView\00", align 16
@.tmr.826 = private unnamed_addr constant [48 x i8] c"crc6452ffdc5b34af3a0f/MaterialActivityIndicator\00", align 16
@.tmr.827 = private unnamed_addr constant [54 x i8] c"crc6452ffdc5b34af3a0f/MauiAccessibilityDelegateCompat\00", align 16
@.tmr.828 = private unnamed_addr constant [44 x i8] c"crc6452ffdc5b34af3a0f/MauiAppCompatEditText\00", align 16
@.tmr.829 = private unnamed_addr constant [34 x i8] c"crc6452ffdc5b34af3a0f/MauiBoxView\00", align 16
@.tmr.830 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/MauiDatePicker\00", align 16
@.tmr.831 = private unnamed_addr constant [40 x i8] c"crc6452ffdc5b34af3a0f/MauiHybridWebView\00", align 16
@.tmr.832 = private unnamed_addr constant [46 x i8] c"crc6452ffdc5b34af3a0f/MauiHybridWebViewClient\00", align 16
@.tmr.833 = private unnamed_addr constant [40 x i8] c"crc6452ffdc5b34af3a0f/MauiLayerDrawable\00", align 16
@.tmr.834 = private unnamed_addr constant [41 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialButton\00", align 16
@.tmr.835 = private unnamed_addr constant [63 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialButton_MauiResizableDrawable\00", align 16
@.tmr.836 = private unnamed_addr constant [54 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialContextThemeWrapper\00", align 16
@.tmr.837 = private unnamed_addr constant [59 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputLayout\00", align 16
@.tmr.838 = private unnamed_addr constant [61 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialSearchBarTextInputEditText\00", align 16
@.tmr.839 = private unnamed_addr constant [47 x i8] c"crc6452ffdc5b34af3a0f/ClearButtonClickListener\00", align 16
@.tmr.840 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/MauiMaterialTimePicker\00", align 16
@.tmr.841 = private unnamed_addr constant [38 x i8] c"crc6452ffdc5b34af3a0f/MauiPageControl\00", align 16
@.tmr.842 = private unnamed_addr constant [57 x i8] c"crc6452ffdc5b34af3a0f/MauiPageControl_TEditClickListener\00", align 16
@.tmr.843 = private unnamed_addr constant [33 x i8] c"crc6452ffdc5b34af3a0f/MauiPicker\00", align 16
@.tmr.844 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/MauiPickerBase\00", align 16
@.tmr.845 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/MauiScrollView\00", align 16
@.tmr.846 = private unnamed_addr constant [47 x i8] c"crc6452ffdc5b34af3a0f/MauiHorizontalScrollView\00", align 16
@.tmr.847 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/MauiSearchView\00", align 16
@.tmr.848 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/MauiShapeableImageView\00", align 16
@.tmr.849 = private unnamed_addr constant [49 x i8] c"crc6452ffdc5b34af3a0f/MaterialShapeableImageView\00", align 16
@.tmr.850 = private unnamed_addr constant [36 x i8] c"crc6452ffdc5b34af3a0f/MauiShapeView\00", align 16
@.tmr.851 = private unnamed_addr constant [34 x i8] c"crc6452ffdc5b34af3a0f/MauiStepper\00", align 16
@.tmr.852 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/MauiSwipeRefreshLayout\00", align 16
@.tmr.853 = private unnamed_addr constant [36 x i8] c"crc6452ffdc5b34af3a0f/MauiSwipeView\00", align 16
@.tmr.854 = private unnamed_addr constant [35 x i8] c"crc6452ffdc5b34af3a0f/MauiTextView\00", align 16
@.tmr.855 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/MauiTimePicker\00", align 16
@.tmr.856 = private unnamed_addr constant [42 x i8] c"crc6452ffdc5b34af3a0f/MauiWebChromeClient\00", align 16
@.tmr.857 = private unnamed_addr constant [34 x i8] c"crc6452ffdc5b34af3a0f/MauiWebView\00", align 16
@.tmr.858 = private unnamed_addr constant [40 x i8] c"crc6452ffdc5b34af3a0f/MauiWebViewClient\00", align 16
@.tmr.859 = private unnamed_addr constant [46 x i8] c"crc6452ffdc5b34af3a0f/MauiWindowInsetListener\00", align 16
@.tmr.860 = private unnamed_addr constant [44 x i8] c"microsoft/maui/platform/MauiNavHostFragment\00", align 16
@.tmr.861 = private unnamed_addr constant [65 x i8] c"crc6452ffdc5b34af3a0f/NavigationRootManager_ElementBasedFragment\00", align 16
@.tmr.862 = private unnamed_addr constant [45 x i8] c"crc6452ffdc5b34af3a0f/NavigationViewFragment\00", align 16
@.tmr.863 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/ScopedFragment\00", align 16
@.tmr.864 = private unnamed_addr constant [55 x i8] c"crc6452ffdc5b34af3a0f/StackNavigationManager_Callbacks\00", align 16
@.tmr.865 = private unnamed_addr constant [35 x i8] c"crc6452ffdc5b34af3a0f/ViewFragment\00", align 16
@.tmr.866 = private unnamed_addr constant [48 x i8] c"crc6452ffdc5b34af3a0f/PlatformTouchGraphicsView\00", align 16
@.tmr.867 = private unnamed_addr constant [43 x i8] c"crc6452ffdc5b34af3a0f/StepperHandlerHolder\00", align 16
@.tmr.868 = private unnamed_addr constant [60 x i8] c"crc6452ffdc5b34af3a0f/StepperHandlerManager_StepperListener\00", align 16
@.tmr.869 = private unnamed_addr constant [37 x i8] c"crc6452ffdc5b34af3a0f/SwipeViewPager\00", align 16
@.tmr.870 = private unnamed_addr constant [57 x i8] c"crc6452ffdc5b34af3a0f/WebViewExtensions_JavascriptResult\00", align 16
@.tmr.871 = private unnamed_addr constant [34 x i8] c"crc6452ffdc5b34af3a0f/WrapperView\00", align 16
@.tmr.872 = private unnamed_addr constant [56 x i8] c"crc64fcf28c0e24b4cc31/ButtonHandler_ButtonClickListener\00", align 16
@.tmr.873 = private unnamed_addr constant [56 x i8] c"crc64fcf28c0e24b4cc31/ButtonHandler_ButtonTouchListener\00", align 16
@.tmr.874 = private unnamed_addr constant [68 x i8] c"crc64fcf28c0e24b4cc31/MaterialDatePickerPositiveButtonClickListener\00", align 16
@.tmr.875 = private unnamed_addr constant [56 x i8] c"crc64fcf28c0e24b4cc31/MaterialDatePickerDismissListener\00", align 16
@.tmr.876 = private unnamed_addr constant [61 x i8] c"crc64fcf28c0e24b4cc31/EntryHandler2_ClearButtonClickListener\00", align 16
@.tmr.877 = private unnamed_addr constant [76 x i8] c"crc64fcf28c0e24b4cc31/HybridWebViewHandler_HybridWebViewJavaScriptInterface\00", align 16
@.tmr.878 = private unnamed_addr constant [59 x i8] c"crc64fcf28c0e24b4cc31/SearchBarHandler_FocusChangeListener\00", align 16
@.tmr.879 = private unnamed_addr constant [58 x i8] c"crc64fcf28c0e24b4cc31/SliderHandler_SeekBarChangeListener\00", align 16
@.tmr.880 = private unnamed_addr constant [58 x i8] c"crc64fcf28c0e24b4cc31/SwitchHandler_CheckedChangeListener\00", align 16
@.tmr.881 = private unnamed_addr constant [68 x i8] c"crc64fcf28c0e24b4cc31/MaterialTimePickerPositiveButtonClickListener\00", align 16
@.tmr.882 = private unnamed_addr constant [56 x i8] c"crc64fcf28c0e24b4cc31/MaterialTimePickerDismissListener\00", align 16
@.tmr.883 = private unnamed_addr constant [54 x i8] c"crc64fcf28c0e24b4cc31/ToolbarHandler_ProcessBackClick\00", align 16
@.tmr.884 = private unnamed_addr constant [50 x i8] c"crc64b5e713d400f589b7/LinearGradientShaderFactory\00", align 16
@.tmr.885 = private unnamed_addr constant [50 x i8] c"crc64b5e713d400f589b7/RadialGradientShaderFactory\00", align 16
@.tmr.886 = private unnamed_addr constant [35 x i8] c"crc64b5e713d400f589b7/MauiDrawable\00", align 16
@.tmr.887 = private unnamed_addr constant [59 x i8] c"crc64a096dc44ad241142/PlatformTicker_DurationScaleListener\00", align 16
@.tmr.888 = private unnamed_addr constant [39 x i8] c"androidx/viewpager/widget/PagerAdapter\00", align 16
@.tmr.889 = private unnamed_addr constant [36 x i8] c"androidx/viewpager/widget/ViewPager\00", align 16
@.tmr.890 = private unnamed_addr constant [60 x i8] c"androidx/viewpager/widget/ViewPager$OnAdapterChangeListener\00", align 16
@.tmr.891 = private unnamed_addr constant [76 x i8] c"mono/androidx/viewpager/widget/ViewPager_OnAdapterChangeListenerImplementor\00", align 16
@.tmr.892 = private unnamed_addr constant [57 x i8] c"androidx/viewpager/widget/ViewPager$OnPageChangeListener\00", align 16
@.tmr.893 = private unnamed_addr constant [73 x i8] c"mono/androidx/viewpager/widget/ViewPager_OnPageChangeListenerImplementor\00", align 16
@.tmr.894 = private unnamed_addr constant [52 x i8] c"androidx/viewpager/widget/ViewPager$PageTransformer\00", align 16
@.tmr.895 = private unnamed_addr constant [52 x i8] c"androidx/coordinatorlayout/widget/CoordinatorLayout\00", align 16
@.tmr.896 = private unnamed_addr constant [61 x i8] c"androidx/coordinatorlayout/widget/CoordinatorLayout$Behavior\00", align 16
@.tmr.897 = private unnamed_addr constant [65 x i8] c"androidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams\00", align 16
@.tmr.898 = private unnamed_addr constant [58 x i8] c"com/google/android/material/timepicker/MaterialTimePicker\00", align 16
@.tmr.899 = private unnamed_addr constant [66 x i8] c"com/google/android/material/timepicker/MaterialTimePicker$Builder\00", align 16
@.tmr.900 = private unnamed_addr constant [54 x i8] c"com/google/android/material/textview/MaterialTextView\00", align 16
@.tmr.901 = private unnamed_addr constant [50 x i8] c"com/google/android/material/slider/LabelFormatter\00", align 16
@.tmr.902 = private unnamed_addr constant [42 x i8] c"com/google/android/material/slider/Slider\00", align 16
@.tmr.903 = private unnamed_addr constant [50 x i8] c"com/google/android/material/shape/CornerTreatment\00", align 16
@.tmr.904 = private unnamed_addr constant [48 x i8] c"com/google/android/material/shape/EdgeTreatment\00", align 16
@.tmr.905 = private unnamed_addr constant [45 x i8] c"com/google/android/material/shape/CornerSize\00", align 16
@.tmr.906 = private unnamed_addr constant [56 x i8] c"com/google/android/material/shape/MaterialShapeDrawable\00", align 16
@.tmr.907 = private unnamed_addr constant [83 x i8] c"com/google/android/material/shape/MaterialShapeDrawable$MaterialShapeDrawableState\00", align 16
@.tmr.908 = private unnamed_addr constant [55 x i8] c"com/google/android/material/shape/ShapeAppearanceModel\00", align 16
@.tmr.909 = private unnamed_addr constant [63 x i8] c"com/google/android/material/shape/ShapeAppearanceModel$Builder\00", align 16
@.tmr.910 = private unnamed_addr constant [79 x i8] c"com/google/android/material/shape/ShapeAppearanceModel$CornerSizeUnaryOperator\00", align 16
@.tmr.911 = private unnamed_addr constant [44 x i8] c"com/google/android/material/shape/ShapePath\00", align 16
@.tmr.912 = private unnamed_addr constant [49 x i8] c"com/google/android/material/shape/ShapePathModel\00", align 16
@.tmr.913 = private unnamed_addr constant [60 x i8] c"com/google/android/material/radiobutton/MaterialRadioButton\00", align 16
@.tmr.914 = private unnamed_addr constant [76 x i8] c"com/google/android/material/progressindicator/AnimatorDurationScaleProvider\00", align 16
@.tmr.915 = private unnamed_addr constant [68 x i8] c"com/google/android/material/progressindicator/BaseProgressIndicator\00", align 16
@.tmr.916 = private unnamed_addr constant [72 x i8] c"com/google/android/material/progressindicator/CircularProgressIndicator\00", align 16
@.tmr.917 = private unnamed_addr constant [70 x i8] c"com/google/android/material/progressindicator/LinearProgressIndicator\00", align 16
@.tmr.918 = private unnamed_addr constant [58 x i8] c"com/google/android/material/materialswitch/MaterialSwitch\00", align 16
@.tmr.919 = private unnamed_addr constant [57 x i8] c"com/google/android/material/imageview/ShapeableImageView\00", align 16
@.tmr.920 = private unnamed_addr constant [63 x i8] c"com/google/android/material/elevation/ElevationOverlayProvider\00", align 16
@.tmr.921 = private unnamed_addr constant [62 x i8] c"com/google/android/material/dialog/MaterialAlertDialogBuilder\00", align 16
@.tmr.922 = private unnamed_addr constant [59 x i8] c"com/google/android/material/datepicker/CalendarConstraints\00", align 16
@.tmr.923 = private unnamed_addr constant [67 x i8] c"com/google/android/material/datepicker/CalendarConstraints$Builder\00", align 16
@.tmr.924 = private unnamed_addr constant [73 x i8] c"com/google/android/material/datepicker/CalendarConstraints$DateValidator\00", align 16
@.tmr.925 = private unnamed_addr constant [62 x i8] c"com/google/android/material/datepicker/CompositeDateValidator\00", align 16
@.tmr.926 = private unnamed_addr constant [66 x i8] c"com/google/android/material/datepicker/DateValidatorPointBackward\00", align 16
@.tmr.927 = private unnamed_addr constant [65 x i8] c"com/google/android/material/datepicker/DateValidatorPointForward\00", align 16
@.tmr.928 = private unnamed_addr constant [56 x i8] c"com/google/android/material/datepicker/DayViewDecorator\00", align 16
@.tmr.929 = private unnamed_addr constant [52 x i8] c"com/google/android/material/datepicker/DateSelector\00", align 16
@.tmr.930 = private unnamed_addr constant [83 x i8] c"com/google/android/material/datepicker/MaterialPickerOnPositiveButtonClickListener\00", align 16
@.tmr.931 = private unnamed_addr constant [58 x i8] c"com/google/android/material/datepicker/MaterialDatePicker\00", align 16
@.tmr.932 = private unnamed_addr constant [66 x i8] c"com/google/android/material/datepicker/MaterialDatePicker$Builder\00", align 16
@.tmr.933 = private unnamed_addr constant [66 x i8] c"com/google/android/material/datepicker/OnSelectionChangedListener\00", align 16
@.tmr.934 = private unnamed_addr constant [54 x i8] c"com/google/android/material/checkbox/MaterialCheckBox\00", align 16
@.tmr.935 = private unnamed_addr constant [84 x i8] c"com/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener\00", align 16
@.tmr.936 = private unnamed_addr constant [100 x i8] c"mono/com/google/android/material/checkbox/MaterialCheckBox_OnCheckedStateChangedListenerImplementor\00", align 16
@.tmr.937 = private unnamed_addr constant [77 x i8] c"com/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener\00", align 16
@.tmr.938 = private unnamed_addr constant [93 x i8] c"mono/com/google/android/material/checkbox/MaterialCheckBox_OnErrorChangedListenerImplementor\00", align 16
@.tmr.939 = private unnamed_addr constant [50 x i8] c"com/google/android/material/button/MaterialButton\00", align 16
@.tmr.940 = private unnamed_addr constant [74 x i8] c"com/google/android/material/button/MaterialButton$OnCheckedChangeListener\00", align 16
@.tmr.941 = private unnamed_addr constant [90 x i8] c"mono/com/google/android/material/button/MaterialButton_OnCheckedChangeListenerImplementor\00", align 16
@.tmr.942 = private unnamed_addr constant [60 x i8] c"com/google/android/material/bottomsheet/BottomSheetBehavior\00", align 16
@.tmr.943 = private unnamed_addr constant [80 x i8] c"com/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback\00", align 16
@.tmr.944 = private unnamed_addr constant [58 x i8] c"com/google/android/material/bottomsheet/BottomSheetDialog\00", align 16
@.tmr.945 = private unnamed_addr constant [48 x i8] c"com/google/android/material/badge/BadgeDrawable\00", align 16
@.tmr.946 = private unnamed_addr constant [57 x i8] c"com/google/android/material/navigation/NavigationBarView\00", align 16
@.tmr.947 = private unnamed_addr constant [82 x i8] c"com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener\00", align 16
@.tmr.948 = private unnamed_addr constant [98 x i8] c"mono/com/google/android/material/navigation/NavigationBarView_OnItemReselectedListenerImplementor\00", align 16
@.tmr.949 = private unnamed_addr constant [80 x i8] c"com/google/android/material/navigation/NavigationBarView$OnItemSelectedListener\00", align 16
@.tmr.950 = private unnamed_addr constant [96 x i8] c"mono/com/google/android/material/navigation/NavigationBarView_OnItemSelectedListenerImplementor\00", align 16
@.tmr.951 = private unnamed_addr constant [61 x i8] c"com/google/android/material/navigation/NavigationBarItemView\00", align 16
@.tmr.952 = private unnamed_addr constant [61 x i8] c"com/google/android/material/navigation/NavigationBarMenuView\00", align 16
@.tmr.953 = private unnamed_addr constant [62 x i8] c"com/google/android/material/navigation/NavigationBarPresenter\00", align 16
@.tmr.954 = private unnamed_addr constant [54 x i8] c"com/google/android/material/navigation/NavigationView\00", align 16
@.tmr.955 = private unnamed_addr constant [87 x i8] c"com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener\00", align 16
@.tmr.956 = private unnamed_addr constant [103 x i8] c"mono/com/google/android/material/navigation/NavigationView_OnNavigationItemSelectedListenerImplementor\00", align 16
@.tmr.957 = private unnamed_addr constant [54 x i8] c"com/google/android/material/textfield/TextInputLayout\00", align 16
@.tmr.958 = private unnamed_addr constant [76 x i8] c"com/google/android/material/textfield/TextInputLayout$AccessibilityDelegate\00", align 16
@.tmr.959 = private unnamed_addr constant [68 x i8] c"com/google/android/material/textfield/TextInputLayout$LengthCounter\00", align 16
@.tmr.960 = private unnamed_addr constant [81 x i8] c"com/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener\00", align 16
@.tmr.961 = private unnamed_addr constant [97 x i8] c"mono/com/google/android/material/textfield/TextInputLayout_OnEditTextAttachedListenerImplementor\00", align 16
@.tmr.962 = private unnamed_addr constant [79 x i8] c"com/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener\00", align 16
@.tmr.963 = private unnamed_addr constant [95 x i8] c"mono/com/google/android/material/textfield/TextInputLayout_OnEndIconChangedListenerImplementor\00", align 16
@.tmr.964 = private unnamed_addr constant [56 x i8] c"com/google/android/material/textfield/TextInputEditText\00", align 16
@.tmr.965 = private unnamed_addr constant [43 x i8] c"com/google/android/material/tabs/TabLayout\00", align 16
@.tmr.966 = private unnamed_addr constant [51 x i8] c"com/google/android/material/tabs/TabLayout$TabView\00", align 16
@.tmr.967 = private unnamed_addr constant [69 x i8] c"com/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener\00", align 16
@.tmr.968 = private unnamed_addr constant [85 x i8] c"mono/com/google/android/material/tabs/TabLayout_BaseOnTabSelectedListenerImplementor\00", align 16
@.tmr.969 = private unnamed_addr constant [65 x i8] c"com/google/android/material/tabs/TabLayout$OnTabSelectedListener\00", align 16
@.tmr.970 = private unnamed_addr constant [47 x i8] c"com/google/android/material/tabs/TabLayout$Tab\00", align 16
@.tmr.971 = private unnamed_addr constant [51 x i8] c"com/google/android/material/tabs/TabLayoutMediator\00", align 16
@.tmr.972 = private unnamed_addr constant [76 x i8] c"com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy\00", align 16
@.tmr.973 = private unnamed_addr constant [67 x i8] c"com/google/android/material/internal/StaticLayoutBuilderConfigurer\00", align 16
@.tmr.974 = private unnamed_addr constant [60 x i8] c"com/google/android/material/internal/ScrimInsetsFrameLayout\00", align 16
@.tmr.975 = private unnamed_addr constant [70 x i8] c"com/google/android/material/bottomnavigation/BottomNavigationItemView\00", align 16
@.tmr.976 = private unnamed_addr constant [70 x i8] c"com/google/android/material/bottomnavigation/BottomNavigationMenuView\00", align 16
@.tmr.977 = private unnamed_addr constant [66 x i8] c"com/google/android/material/bottomnavigation/BottomNavigationView\00", align 16
@.tmr.978 = private unnamed_addr constant [101 x i8] c"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener\00", align 16
@.tmr.979 = private unnamed_addr constant [99 x i8] c"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener\00", align 16
@.tmr.980 = private unnamed_addr constant [59 x i8] c"com/google/android/material/appbar/CollapsingToolbarLayout\00", align 16
@.tmr.981 = private unnamed_addr constant [89 x i8] c"com/google/android/material/appbar/CollapsingToolbarLayout$StaticLayoutBuilderConfigurer\00", align 16
@.tmr.982 = private unnamed_addr constant [48 x i8] c"com/google/android/material/appbar/AppBarLayout\00", align 16
@.tmr.983 = private unnamed_addr constant [61 x i8] c"com/google/android/material/appbar/AppBarLayout$BaseBehavior\00", align 16
@.tmr.984 = private unnamed_addr constant [78 x i8] c"com/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback\00", align 16
@.tmr.985 = private unnamed_addr constant [57 x i8] c"com/google/android/material/appbar/AppBarLayout$Behavior\00", align 16
@.tmr.986 = private unnamed_addr constant [66 x i8] c"com/google/android/material/appbar/AppBarLayout$ChildScrollEffect\00", align 16
@.tmr.987 = private unnamed_addr constant [61 x i8] c"com/google/android/material/appbar/AppBarLayout$LayoutParams\00", align 16
@.tmr.988 = private unnamed_addr constant [69 x i8] c"com/google/android/material/appbar/AppBarLayout$LiftOnScrollListener\00", align 16
@.tmr.989 = private unnamed_addr constant [85 x i8] c"mono/com/google/android/material/appbar/AppBarLayout_LiftOnScrollListenerImplementor\00", align 16
@.tmr.990 = private unnamed_addr constant [72 x i8] c"com/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener\00", align 16
@.tmr.991 = private unnamed_addr constant [88 x i8] c"mono/com/google/android/material/appbar/AppBarLayout_OnOffsetChangedListenerImplementor\00", align 16
@.tmr.992 = private unnamed_addr constant [70 x i8] c"com/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior\00", align 16
@.tmr.993 = private unnamed_addr constant [50 x i8] c"com/google/android/material/appbar/HeaderBehavior\00", align 16
@.tmr.994 = private unnamed_addr constant [63 x i8] c"com/google/android/material/appbar/HeaderScrollingViewBehavior\00", align 16
@.tmr.995 = private unnamed_addr constant [51 x i8] c"com/google/android/material/appbar/MaterialToolbar\00", align 16
@.tmr.996 = private unnamed_addr constant [54 x i8] c"com/google/android/material/appbar/ViewOffsetBehavior\00", align 16
@.tmr.997 = private unnamed_addr constant [44 x i8] c"crc6405d3442bc172c5a3/NaluShellItemRenderer\00", align 16
@.tmr.998 = private unnamed_addr constant [71 x i8] c"crc6405d3442bc172c5a3/NaluShellItemRendererNavigationBlurSupportLayout\00", align 16
@.tmr.999 = private unnamed_addr constant [60 x i8] c"crc6405d3442bc172c5a3/NaluShellItemRendererNavigationLayout\00", align 16
@.tmr.1000 = private unnamed_addr constant [55 x i8] c"crc6405d3442bc172c5a3/NaluShellItemRendererOuterLayout\00", align 16
@.tmr.1001 = private unnamed_addr constant [56 x i8] c"crc6405d3442bc172c5a3/NaluShellItemRendererTabBarLayout\00", align 16
@.tmr.1002 = private unnamed_addr constant [48 x i8] c"crc64d03425a244440d8e/AnimatorIsRunningListener\00", align 16
@.tmr.1003 = private unnamed_addr constant [60 x i8] c"crc64d03425a244440d8e/EmptyVirtualScrollRecyclerViewAdapter\00", align 16
@.tmr.1004 = private unnamed_addr constant [64 x i8] c"crc64d03425a244440d8e/VirtualScrollHandler_SwipeRefreshListener\00", align 16
@.tmr.1005 = private unnamed_addr constant [48 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerView\00", align 16
@.tmr.1006 = private unnamed_addr constant [55 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerViewAdapter\00", align 16
@.tmr.1007 = private unnamed_addr constant [68 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerViewLinearSmoothScroller\00", align 16
@.tmr.1008 = private unnamed_addr constant [60 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollHelper\00", align 16
@.tmr.1009 = private unnamed_addr constant [62 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollListener\00", align 16
@.tmr.1010 = private unnamed_addr constant [67 x i8] c"crc64d03425a244440d8e/VirtualScrollRecyclerViewScrollStateListener\00", align 16
@.tmr.1011 = private unnamed_addr constant [55 x i8] c"crc64d03425a244440d8e/VirtualScrollTouchHelperCallback\00", align 16
@.tmr.1012 = private unnamed_addr constant [46 x i8] c"crc64d03425a244440d8e/VirtualScrollViewHolder\00", align 16
@.tmr.1013 = private unnamed_addr constant [47 x i8] c"crc64d03425a244440d8e/VirtualScrollViewWrapper\00", align 16
@.tmr.1014 = private unnamed_addr constant [29 x i8] c"androidx/lifecycle/Lifecycle\00", align 16
@.tmr.1015 = private unnamed_addr constant [35 x i8] c"androidx/lifecycle/Lifecycle$Event\00", align 16
@.tmr.1016 = private unnamed_addr constant [35 x i8] c"androidx/lifecycle/Lifecycle$State\00", align 16
@.tmr.1017 = private unnamed_addr constant [35 x i8] c"androidx/lifecycle/AtomicReference\00", align 16
@.tmr.1018 = private unnamed_addr constant [37 x i8] c"androidx/lifecycle/LifecycleObserver\00", align 16
@.tmr.1019 = private unnamed_addr constant [34 x i8] c"androidx/lifecycle/LifecycleOwner\00", align 16
@.tmr.1020 = private unnamed_addr constant [34 x i8] c"kotlinx/coroutines/CoroutineScope\00", align 16
@.tmr.1021 = private unnamed_addr constant [29 x i8] c"kotlinx/coroutines/flow/Flow\00", align 16
@.tmr.1022 = private unnamed_addr constant [38 x i8] c"kotlinx/coroutines/flow/FlowCollector\00", align 16
@.tmr.1023 = private unnamed_addr constant [42 x i8] c"kotlinx/coroutines/flow/MutableSharedFlow\00", align 16
@.tmr.1024 = private unnamed_addr constant [41 x i8] c"kotlinx/coroutines/flow/MutableStateFlow\00", align 16
@.tmr.1025 = private unnamed_addr constant [35 x i8] c"kotlinx/coroutines/flow/SharedFlow\00", align 16
@.tmr.1026 = private unnamed_addr constant [34 x i8] c"kotlinx/coroutines/flow/StateFlow\00", align 16
@.tmr.1027 = private unnamed_addr constant [46 x i8] c"kotlinx/serialization/DeserializationStrategy\00", align 16
@.tmr.1028 = private unnamed_addr constant [34 x i8] c"kotlinx/serialization/KSerializer\00", align 16
@.tmr.1029 = private unnamed_addr constant [44 x i8] c"kotlinx/serialization/SerializationStrategy\00", align 16
@.tmr.1030 = private unnamed_addr constant [58 x i8] c"kotlinx/serialization/encoding/CompositeDecoder$Companion\00", align 16
@.tmr.1031 = private unnamed_addr constant [48 x i8] c"kotlinx/serialization/encoding/CompositeDecoder\00", align 16
@.tmr.1032 = private unnamed_addr constant [48 x i8] c"kotlinx/serialization/encoding/CompositeEncoder\00", align 16
@.tmr.1033 = private unnamed_addr constant [39 x i8] c"kotlinx/serialization/encoding/Decoder\00", align 16
@.tmr.1034 = private unnamed_addr constant [39 x i8] c"kotlinx/serialization/encoding/Encoder\00", align 16
@.tmr.1035 = private unnamed_addr constant [51 x i8] c"kotlinx/serialization/descriptors/SerialDescriptor\00", align 16
@.tmr.1036 = private unnamed_addr constant [45 x i8] c"kotlinx/serialization/descriptors/SerialKind\00", align 16
@.tmr.1037 = private unnamed_addr constant [20 x i8] c"[Ljava/lang/Object;\00", align 16
@.tmr.1038 = private unnamed_addr constant [3 x i8] c"[Z\00", align 1
@.tmr.1039 = private unnamed_addr constant [3 x i8] c"[B\00", align 1
@.tmr.1040 = private unnamed_addr constant [3 x i8] c"[C\00", align 1
@.tmr.1041 = private unnamed_addr constant [3 x i8] c"[S\00", align 1
@.tmr.1042 = private unnamed_addr constant [3 x i8] c"[I\00", align 1
@.tmr.1043 = private unnamed_addr constant [3 x i8] c"[J\00", align 1
@.tmr.1044 = private unnamed_addr constant [3 x i8] c"[F\00", align 1
@.tmr.1045 = private unnamed_addr constant [3 x i8] c"[D\00", align 1
@.tmr.1046 = private unnamed_addr constant [37 x i8] c"net/dot/jni/internal/JavaProxyObject\00", align 16
@.tmr.1047 = private unnamed_addr constant [40 x i8] c"net/dot/jni/internal/JavaProxyThrowable\00", align 16
@.tmr.1048 = private unnamed_addr constant [24 x i8] c"net/dot/jni/ManagedPeer\00", align 16
@.tmr.1049 = private unnamed_addr constant [36 x i8] c"androidx/lifecycle/SavedStateHandle\00", align 16
@.tmr.1050 = private unnamed_addr constant [47 x i8] c"androidx/recyclerview/widget/GridLayoutManager\00", align 16
@.tmr.1051 = private unnamed_addr constant [62 x i8] c"androidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup\00", align 16
@.tmr.1052 = private unnamed_addr constant [45 x i8] c"androidx/recyclerview/widget/ItemTouchUIUtil\00", align 16
@.tmr.1053 = private unnamed_addr constant [45 x i8] c"androidx/recyclerview/widget/ItemTouchHelper\00", align 16
@.tmr.1054 = private unnamed_addr constant [54 x i8] c"androidx/recyclerview/widget/ItemTouchHelper$Callback\00", align 16
@.tmr.1055 = private unnamed_addr constant [49 x i8] c"androidx/recyclerview/widget/LinearLayoutManager\00", align 16
@.tmr.1056 = private unnamed_addr constant [50 x i8] c"androidx/recyclerview/widget/LinearSmoothScroller\00", align 16
@.tmr.1057 = private unnamed_addr constant [46 x i8] c"androidx/recyclerview/widget/LinearSnapHelper\00", align 16
@.tmr.1058 = private unnamed_addr constant [47 x i8] c"androidx/recyclerview/widget/OrientationHelper\00", align 16
@.tmr.1059 = private unnamed_addr constant [45 x i8] c"androidx/recyclerview/widget/PagerSnapHelper\00", align 16
@.tmr.1060 = private unnamed_addr constant [42 x i8] c"androidx/recyclerview/widget/RecyclerView\00", align 16
@.tmr.1061 = private unnamed_addr constant [50 x i8] c"androidx/recyclerview/widget/RecyclerView$Adapter\00", align 16
@.tmr.1062 = private unnamed_addr constant [73 x i8] c"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy\00", align 16
@.tmr.1063 = private unnamed_addr constant [62 x i8] c"androidx/recyclerview/widget/RecyclerView$AdapterDataObserver\00", align 16
@.tmr.1064 = private unnamed_addr constant [68 x i8] c"androidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback\00", align 16
@.tmr.1065 = private unnamed_addr constant [60 x i8] c"androidx/recyclerview/widget/RecyclerView$EdgeEffectFactory\00", align 16
@.tmr.1066 = private unnamed_addr constant [55 x i8] c"androidx/recyclerview/widget/RecyclerView$ItemAnimator\00", align 16
@.tmr.1067 = private unnamed_addr constant [84 x i8] c"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener\00", align 16
@.tmr.1068 = private unnamed_addr constant [70 x i8] c"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo\00", align 16
@.tmr.1069 = private unnamed_addr constant [57 x i8] c"androidx/recyclerview/widget/RecyclerView$ItemDecoration\00", align 16
@.tmr.1070 = private unnamed_addr constant [56 x i8] c"androidx/recyclerview/widget/RecyclerView$LayoutManager\00", align 16
@.tmr.1071 = private unnamed_addr constant [79 x i8] c"androidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry\00", align 16
@.tmr.1072 = private unnamed_addr constant [67 x i8] c"androidx/recyclerview/widget/RecyclerView$LayoutManager$Properties\00", align 16
@.tmr.1073 = private unnamed_addr constant [55 x i8] c"androidx/recyclerview/widget/RecyclerView$LayoutParams\00", align 16
@.tmr.1074 = private unnamed_addr constant [75 x i8] c"androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener\00", align 16
@.tmr.1075 = private unnamed_addr constant [91 x i8] c"mono/androidx/recyclerview/widget/RecyclerView_OnChildAttachStateChangeListenerImplementor\00", align 16
@.tmr.1076 = private unnamed_addr constant [58 x i8] c"androidx/recyclerview/widget/RecyclerView$OnFlingListener\00", align 16
@.tmr.1077 = private unnamed_addr constant [62 x i8] c"androidx/recyclerview/widget/RecyclerView$OnItemTouchListener\00", align 16
@.tmr.1078 = private unnamed_addr constant [78 x i8] c"mono/androidx/recyclerview/widget/RecyclerView_OnItemTouchListenerImplementor\00", align 16
@.tmr.1079 = private unnamed_addr constant [59 x i8] c"androidx/recyclerview/widget/RecyclerView$OnScrollListener\00", align 16
@.tmr.1080 = private unnamed_addr constant [59 x i8] c"androidx/recyclerview/widget/RecyclerView$RecycledViewPool\00", align 16
@.tmr.1081 = private unnamed_addr constant [51 x i8] c"androidx/recyclerview/widget/RecyclerView$Recycler\00", align 16
@.tmr.1082 = private unnamed_addr constant [59 x i8] c"androidx/recyclerview/widget/RecyclerView$RecyclerListener\00", align 16
@.tmr.1083 = private unnamed_addr constant [75 x i8] c"mono/androidx/recyclerview/widget/RecyclerView_RecyclerListenerImplementor\00", align 16
@.tmr.1084 = private unnamed_addr constant [57 x i8] c"androidx/recyclerview/widget/RecyclerView$SmoothScroller\00", align 16
@.tmr.1085 = private unnamed_addr constant [64 x i8] c"androidx/recyclerview/widget/RecyclerView$SmoothScroller$Action\00", align 16
@.tmr.1086 = private unnamed_addr constant [48 x i8] c"androidx/recyclerview/widget/RecyclerView$State\00", align 16
@.tmr.1087 = private unnamed_addr constant [61 x i8] c"androidx/recyclerview/widget/RecyclerView$ViewCacheExtension\00", align 16
@.tmr.1088 = private unnamed_addr constant [53 x i8] c"androidx/recyclerview/widget/RecyclerView$ViewHolder\00", align 16
@.tmr.1089 = private unnamed_addr constant [63 x i8] c"androidx/recyclerview/widget/RecyclerViewAccessibilityDelegate\00", align 16
@.tmr.1090 = private unnamed_addr constant [40 x i8] c"androidx/recyclerview/widget/SnapHelper\00", align 16
@.tmr.1091 = private unnamed_addr constant [39 x i8] c"androidx/fragment/app/FragmentActivity\00", align 16
@.tmr.1092 = private unnamed_addr constant [37 x i8] c"androidx/fragment/app/DialogFragment\00", align 16
@.tmr.1093 = private unnamed_addr constant [31 x i8] c"androidx/fragment/app/Fragment\00", align 16
@.tmr.1094 = private unnamed_addr constant [42 x i8] c"androidx/fragment/app/Fragment$SavedState\00", align 16
@.tmr.1095 = private unnamed_addr constant [40 x i8] c"androidx/fragment/app/FragmentContainer\00", align 16
@.tmr.1096 = private unnamed_addr constant [44 x i8] c"androidx/fragment/app/FragmentContainerView\00", align 16
@.tmr.1097 = private unnamed_addr constant [38 x i8] c"androidx/fragment/app/FragmentFactory\00", align 16
@.tmr.1098 = private unnamed_addr constant [43 x i8] c"androidx/fragment/app/FragmentHostCallback\00", align 16
@.tmr.1099 = private unnamed_addr constant [38 x i8] c"androidx/fragment/app/FragmentManager\00", align 16
@.tmr.1100 = private unnamed_addr constant [53 x i8] c"androidx/fragment/app/FragmentManager$BackStackEntry\00", align 16
@.tmr.1101 = private unnamed_addr constant [65 x i8] c"androidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks\00", align 16
@.tmr.1102 = private unnamed_addr constant [65 x i8] c"androidx/fragment/app/FragmentManager$OnBackStackChangedListener\00", align 16
@.tmr.1103 = private unnamed_addr constant [81 x i8] c"mono/androidx/fragment/app/FragmentManager_OnBackStackChangedListenerImplementor\00", align 16
@.tmr.1104 = private unnamed_addr constant [42 x i8] c"androidx/fragment/app/FragmentTransaction\00", align 16
@.tmr.1105 = private unnamed_addr constant [47 x i8] c"androidx/fragment/app/FragmentOnAttachListener\00", align 16
@.tmr.1106 = private unnamed_addr constant [63 x i8] c"mono/androidx/fragment/app/FragmentOnAttachListenerImplementor\00", align 16
@.tmr.1107 = private unnamed_addr constant [45 x i8] c"androidx/fragment/app/FragmentResultListener\00", align 16
@.tmr.1108 = private unnamed_addr constant [52 x i8] c"androidx/fragment/app/strictmode/FragmentStrictMode\00", align 16
@.tmr.1109 = private unnamed_addr constant [59 x i8] c"androidx/fragment/app/strictmode/FragmentStrictMode$Policy\00", align 16
@.tmr.1110 = private unnamed_addr constant [43 x i8] c"androidx/fragment/app/strictmode/Violation\00", align 16
@.tmr.1111 = private unnamed_addr constant [38 x i8] c"androidx/collection/SparseArrayCompat\00", align 16
@.tmr.1112 = private unnamed_addr constant [48 x i8] c"crc646c15a5cc8491a09d/ClippableContentViewGroup\00", align 16
@.tmr.1113 = private unnamed_addr constant [55 x i8] c"crc64f728827fec74e9c3/TapWindowTracker_GestureListener\00", align 16
@.tmr.1114 = private unnamed_addr constant [40 x i8] c"crc64f728827fec74e9c3/Toolbar_Container\00", align 16
@.tmr.1115 = private unnamed_addr constant [48 x i8] c"crc64338477404e88479c/ColorChangeRevealDrawable\00", align 16
@.tmr.1116 = private unnamed_addr constant [52 x i8] c"crc64338477404e88479c/ControlsAccessibilityDelegate\00", align 16
@.tmr.1117 = private unnamed_addr constant [48 x i8] c"crc64338477404e88479c/DragAndDropGestureHandler\00", align 16
@.tmr.1118 = private unnamed_addr constant [69 x i8] c"crc64338477404e88479c/DragAndDropGestureHandler_CustomLocalStateData\00", align 16
@.tmr.1119 = private unnamed_addr constant [66 x i8] c"crc64338477404e88479c/ToolbarExtensions_ToolbarTitleIconImageView\00", align 16
@.tmr.1120 = private unnamed_addr constant [72 x i8] c"crc64338477404e88479c/ToolbarExtensions_AccessibilityDelegateCompatImpl\00", align 16
@.tmr.1121 = private unnamed_addr constant [40 x i8] c"crc64338477404e88479c/FragmentContainer\00", align 16
@.tmr.1122 = private unnamed_addr constant [46 x i8] c"crc64338477404e88479c/GenericAnimatorListener\00", align 16
@.tmr.1123 = private unnamed_addr constant [50 x i8] c"crc64338477404e88479c/GenericGlobalLayoutListener\00", align 16
@.tmr.1124 = private unnamed_addr constant [47 x i8] c"crc64338477404e88479c/GenericMenuClickListener\00", align 16
@.tmr.1125 = private unnamed_addr constant [45 x i8] c"crc64338477404e88479c/GradientStrokeDrawable\00", align 16
@.tmr.1126 = private unnamed_addr constant [43 x i8] c"crc64338477404e88479c/InnerGestureListener\00", align 16
@.tmr.1127 = private unnamed_addr constant [41 x i8] c"crc64338477404e88479c/InnerScaleListener\00", align 16
@.tmr.1128 = private unnamed_addr constant [36 x i8] c"crc64338477404e88479c/MauiViewPager\00", align 16
@.tmr.1129 = private unnamed_addr constant [54 x i8] c"crc64338477404e88479c/MultiPageFragmentStateAdapter_1\00", align 16
@.tmr.1130 = private unnamed_addr constant [44 x i8] c"crc64338477404e88479c/PointerGestureHandler\00", align 16
@.tmr.1131 = private unnamed_addr constant [47 x i8] c"crc64338477404e88479c/TapAndPanGestureDetector\00", align 16
@.tmr.1132 = private unnamed_addr constant [59 x i8] c"crc64338477404e88479c/ModalNavigationManager_ModalFragment\00", align 16
@.tmr.1133 = private unnamed_addr constant [81 x i8] c"crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog\00", align 16
@.tmr.1134 = private unnamed_addr constant [90 x i8] c"crc64338477404e88479c/ModalNavigationManager_ModalFragment_CustomComponentDialog_CallBack\00", align 16
@.tmr.1135 = private unnamed_addr constant [36 x i8] c"crc640ec207abc449b2ca/ContainerView\00", align 16
@.tmr.1136 = private unnamed_addr constant [40 x i8] c"crc640ec207abc449b2ca/CustomFrameLayout\00", align 16
@.tmr.1137 = private unnamed_addr constant [43 x i8] c"crc640ec207abc449b2ca/ShellContentFragment\00", align 16
@.tmr.1138 = private unnamed_addr constant [40 x i8] c"crc640ec207abc449b2ca/ShellFlyoutLayout\00", align 16
@.tmr.1139 = private unnamed_addr constant [49 x i8] c"crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter\00", align 16
@.tmr.1140 = private unnamed_addr constant [67 x i8] c"crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ShellLinearLayout\00", align 16
@.tmr.1141 = private unnamed_addr constant [67 x i8] c"crc640ec207abc449b2ca/ShellFlyoutRecyclerAdapter_ElementViewHolder\00", align 16
@.tmr.1142 = private unnamed_addr constant [42 x i8] c"crc640ec207abc449b2ca/ShellFlyoutRenderer\00", align 16
@.tmr.1143 = private unnamed_addr constant [58 x i8] c"crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer\00", align 16
@.tmr.1144 = private unnamed_addr constant [89 x i8] c"crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_ShellFlyoutWindowInsetListener\00", align 16
@.tmr.1145 = private unnamed_addr constant [74 x i8] c"crc640ec207abc449b2ca/ShellFlyoutTemplatedContentRenderer_HeaderContainer\00", align 16
@.tmr.1146 = private unnamed_addr constant [44 x i8] c"crc640ec207abc449b2ca/RecyclerViewContainer\00", align 16
@.tmr.1147 = private unnamed_addr constant [42 x i8] c"crc640ec207abc449b2ca/ScrollLayoutManager\00", align 16
@.tmr.1148 = private unnamed_addr constant [45 x i8] c"crc640ec207abc449b2ca/ShellFragmentContainer\00", align 16
@.tmr.1149 = private unnamed_addr constant [48 x i8] c"crc640ec207abc449b2ca/ShellFragmentStateAdapter\00", align 16
@.tmr.1150 = private unnamed_addr constant [40 x i8] c"crc640ec207abc449b2ca/ShellItemRenderer\00", align 16
@.tmr.1151 = private unnamed_addr constant [44 x i8] c"crc640ec207abc449b2ca/ShellItemRendererBase\00", align 16
@.tmr.1152 = private unnamed_addr constant [41 x i8] c"crc640ec207abc449b2ca/ShellPageContainer\00", align 16
@.tmr.1153 = private unnamed_addr constant [38 x i8] c"crc640ec207abc449b2ca/ShellSearchView\00", align 16
@.tmr.1154 = private unnamed_addr constant [58 x i8] c"crc640ec207abc449b2ca/ShellSearchView_ClipDrawableWrapper\00", align 16
@.tmr.1155 = private unnamed_addr constant [45 x i8] c"crc640ec207abc449b2ca/ShellSearchViewAdapter\00", align 16
@.tmr.1156 = private unnamed_addr constant [58 x i8] c"crc640ec207abc449b2ca/ShellSearchViewAdapter_CustomFilter\00", align 16
@.tmr.1157 = private unnamed_addr constant [59 x i8] c"crc640ec207abc449b2ca/ShellSearchViewAdapter_ObjectWrapper\00", align 16
@.tmr.1158 = private unnamed_addr constant [43 x i8] c"crc640ec207abc449b2ca/ShellSectionRenderer\00", align 16
@.tmr.1159 = private unnamed_addr constant [64 x i8] c"crc640ec207abc449b2ca/ShellSectionRenderer_ViewPagerPageChanged\00", align 16
@.tmr.1160 = private unnamed_addr constant [42 x i8] c"crc640ec207abc449b2ca/ShellToolbarTracker\00", align 16
@.tmr.1161 = private unnamed_addr constant [67 x i8] c"crc640ec207abc449b2ca/ShellToolbarTracker_FlyoutIconDrawerDrawable\00", align 16
@.tmr.1162 = private unnamed_addr constant [49 x i8] c"crc649ff77a65592e7d55/TabbedPageManager_TempView\00", align 16
@.tmr.1163 = private unnamed_addr constant [50 x i8] c"crc649ff77a65592e7d55/TabbedPageManager_Listeners\00", align 16
@.tmr.1164 = private unnamed_addr constant [44 x i8] c"crc645d80431ce5f73f11/CarouselViewAdapter_2\00", align 16
@.tmr.1165 = private unnamed_addr constant [39 x i8] c"crc645d80431ce5f73f11/EmptyViewAdapter\00", align 16
@.tmr.1166 = private unnamed_addr constant [50 x i8] c"crc645d80431ce5f73f11/GroupableItemsViewAdapter_2\00", align 16
@.tmr.1167 = private unnamed_addr constant [41 x i8] c"crc645d80431ce5f73f11/ItemsViewAdapter_2\00", align 16
@.tmr.1168 = private unnamed_addr constant [52 x i8] c"crc645d80431ce5f73f11/ReorderableItemsViewAdapter_2\00", align 16
@.tmr.1169 = private unnamed_addr constant [51 x i8] c"crc645d80431ce5f73f11/SelectableItemsViewAdapter_2\00", align 16
@.tmr.1170 = private unnamed_addr constant [51 x i8] c"crc645d80431ce5f73f11/StructuredItemsViewAdapter_2\00", align 16
@.tmr.1171 = private unnamed_addr constant [52 x i8] c"crc645d80431ce5f73f11/CarouselSpacingItemDecoration\00", align 16
@.tmr.1172 = private unnamed_addr constant [51 x i8] c"crc645d80431ce5f73f11/CarouselViewOnScrollListener\00", align 16
@.tmr.1173 = private unnamed_addr constant [41 x i8] c"crc645d80431ce5f73f11/DataChangeObserver\00", align 16
@.tmr.1174 = private unnamed_addr constant [47 x i8] c"crc645d80431ce5f73f11/GridLayoutSpanSizeLookup\00", align 16
@.tmr.1175 = private unnamed_addr constant [38 x i8] c"crc645d80431ce5f73f11/ItemContentView\00", align 16
@.tmr.1176 = private unnamed_addr constant [47 x i8] c"crc645d80431ce5f73f11/MauiCarouselRecyclerView\00", align 16
@.tmr.1177 = private unnamed_addr constant [82 x i8] c"crc645d80431ce5f73f11/MauiCarouselRecyclerView_CarouselViewOnGlobalLayoutListener\00", align 16
@.tmr.1178 = private unnamed_addr constant [41 x i8] c"crc645d80431ce5f73f11/MauiRecyclerView_3\00", align 16
@.tmr.1179 = private unnamed_addr constant [47 x i8] c"crc645d80431ce5f73f11/PositionalSmoothScroller\00", align 16
@.tmr.1180 = private unnamed_addr constant [51 x i8] c"crc645d80431ce5f73f11/RecyclerViewScrollListener_2\00", align 16
@.tmr.1181 = private unnamed_addr constant [35 x i8] c"crc645d80431ce5f73f11/ScrollHelper\00", align 16
@.tmr.1182 = private unnamed_addr constant [43 x i8] c"crc645d80431ce5f73f11/SelectableViewHolder\00", align 16
@.tmr.1183 = private unnamed_addr constant [52 x i8] c"crc645d80431ce5f73f11/SimpleItemTouchHelperCallback\00", align 16
@.tmr.1184 = private unnamed_addr constant [39 x i8] c"crc645d80431ce5f73f11/SimpleViewHolder\00", align 16
@.tmr.1185 = private unnamed_addr constant [43 x i8] c"crc645d80431ce5f73f11/SizedItemContentView\00", align 16
@.tmr.1186 = private unnamed_addr constant [39 x i8] c"crc645d80431ce5f73f11/CenterSnapHelper\00", align 16
@.tmr.1187 = private unnamed_addr constant [37 x i8] c"crc645d80431ce5f73f11/EdgeSnapHelper\00", align 16
@.tmr.1188 = private unnamed_addr constant [42 x i8] c"crc645d80431ce5f73f11/EndSingleSnapHelper\00", align 16
@.tmr.1189 = private unnamed_addr constant [36 x i8] c"crc645d80431ce5f73f11/EndSnapHelper\00", align 16
@.tmr.1190 = private unnamed_addr constant [42 x i8] c"crc645d80431ce5f73f11/NongreedySnapHelper\00", align 16
@.tmr.1191 = private unnamed_addr constant [64 x i8] c"crc645d80431ce5f73f11/NongreedySnapHelper_InitialScrollListener\00", align 16
@.tmr.1192 = private unnamed_addr constant [39 x i8] c"crc645d80431ce5f73f11/SingleSnapHelper\00", align 16
@.tmr.1193 = private unnamed_addr constant [44 x i8] c"crc645d80431ce5f73f11/StartSingleSnapHelper\00", align 16
@.tmr.1194 = private unnamed_addr constant [38 x i8] c"crc645d80431ce5f73f11/StartSnapHelper\00", align 16
@.tmr.1195 = private unnamed_addr constant [44 x i8] c"crc645d80431ce5f73f11/SpacingItemDecoration\00", align 16
@.tmr.1196 = private unnamed_addr constant [46 x i8] c"crc645d80431ce5f73f11/TemplatedItemViewHolder\00", align 16
@.tmr.1197 = private unnamed_addr constant [37 x i8] c"crc645d80431ce5f73f11/TextViewHolder\00", align 16
@.tmr.1198 = private unnamed_addr constant [36 x i8] c"crc64e1fb321c08285b90/FrameRenderer\00", align 16
@.tmr.1199 = private unnamed_addr constant [35 x i8] c"crc64e1fb321c08285b90/ViewRenderer\00", align 16
@.tmr.1200 = private unnamed_addr constant [37 x i8] c"crc64e1fb321c08285b90/ViewRenderer_2\00", align 16
@.tmr.1201 = private unnamed_addr constant [46 x i8] c"crc64e1fb321c08285b90/VisualElementRenderer_1\00", align 16
@.tmr.1202 = private unnamed_addr constant [35 x i8] c"crc64e1fb321c08285b90/BaseCellView\00", align 16
@.tmr.1203 = private unnamed_addr constant [34 x i8] c"crc64e1fb321c08285b90/CellAdapter\00", align 16
@.tmr.1204 = private unnamed_addr constant [50 x i8] c"crc64e1fb321c08285b90/CellRenderer_RendererHolder\00", align 16
@.tmr.1205 = private unnamed_addr constant [45 x i8] c"crc64e1fb321c08285b90/ConditionalFocusLayout\00", align 16
@.tmr.1206 = private unnamed_addr constant [40 x i8] c"crc64e1fb321c08285b90/EntryCellEditText\00", align 16
@.tmr.1207 = private unnamed_addr constant [36 x i8] c"crc64e1fb321c08285b90/EntryCellView\00", align 16
@.tmr.1208 = private unnamed_addr constant [45 x i8] c"crc64e1fb321c08285b90/GroupedListViewAdapter\00", align 16
@.tmr.1209 = private unnamed_addr constant [38 x i8] c"crc64e1fb321c08285b90/ListViewAdapter\00", align 16
@.tmr.1210 = private unnamed_addr constant [39 x i8] c"crc64e1fb321c08285b90/ListViewRenderer\00", align 16
@.tmr.1211 = private unnamed_addr constant [49 x i8] c"crc64e1fb321c08285b90/ListViewRenderer_Container\00", align 16
@.tmr.1212 = private unnamed_addr constant [82 x i8] c"crc64e1fb321c08285b90/ListViewRenderer_SwipeRefreshLayoutWithFixedNestedScrolling\00", align 16
@.tmr.1213 = private unnamed_addr constant [74 x i8] c"crc64e1fb321c08285b90/ListViewRenderer_ListViewSwipeRefreshLayoutListener\00", align 16
@.tmr.1214 = private unnamed_addr constant [62 x i8] c"crc64e1fb321c08285b90/ListViewRenderer_ListViewScrollDetector\00", align 16
@.tmr.1215 = private unnamed_addr constant [37 x i8] c"crc64e1fb321c08285b90/SwitchCellView\00", align 16
@.tmr.1216 = private unnamed_addr constant [52 x i8] c"crc64e1fb321c08285b90/TextCellRenderer_TextCellView\00", align 16
@.tmr.1217 = private unnamed_addr constant [57 x i8] c"crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer\00", align 16
@.tmr.1218 = private unnamed_addr constant [76 x i8] c"crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_TapGestureListener\00", align 16
@.tmr.1219 = private unnamed_addr constant [82 x i8] c"crc64e1fb321c08285b90/ViewCellRenderer_ViewCellContainer_LongPressGestureListener\00", align 16
@.tmr.1220 = private unnamed_addr constant [45 x i8] c"crc64e1fb321c08285b90/TableViewModelRenderer\00", align 16
@.tmr.1221 = private unnamed_addr constant [40 x i8] c"crc64e1fb321c08285b90/TableViewRenderer\00", align 16
@.tmr.1222 = private unnamed_addr constant [39 x i8] c"androidx/savedstate/SavedStateRegistry\00", align 16
@.tmr.1223 = private unnamed_addr constant [58 x i8] c"androidx/savedstate/SavedStateRegistry$SavedStateProvider\00", align 16
@.tmr.1224 = private unnamed_addr constant [50 x i8] c"androidx/appcompat/content/res/AppCompatResources\00", align 16
@.tmr.1225 = private unnamed_addr constant [59 x i8] c"androidx/appcompat/graphics/drawable/DrawableWrapperCompat\00", align 16
@.tmr.1226 = private unnamed_addr constant [16 x i8] c"kotlin/Function\00", align 16
@.tmr.1227 = private unnamed_addr constant [26 x i8] c"kotlin/sequences/Sequence\00", align 16
@.tmr.1228 = private unnamed_addr constant [33 x i8] c"kotlin/reflect/KAnnotatedElement\00", align 16
@.tmr.1229 = private unnamed_addr constant [25 x i8] c"kotlin/reflect/KCallable\00", align 16
@.tmr.1230 = private unnamed_addr constant [22 x i8] c"kotlin/reflect/KClass\00", align 16
@.tmr.1231 = private unnamed_addr constant [27 x i8] c"kotlin/reflect/KClassifier\00", align 16
@.tmr.1232 = private unnamed_addr constant [37 x i8] c"kotlin/reflect/KDeclarationContainer\00", align 16
@.tmr.1233 = private unnamed_addr constant [25 x i8] c"kotlin/reflect/KFunction\00", align 16
@.tmr.1234 = private unnamed_addr constant [31 x i8] c"kotlin/reflect/KParameter$Kind\00", align 16
@.tmr.1235 = private unnamed_addr constant [26 x i8] c"kotlin/reflect/KParameter\00", align 16
@.tmr.1236 = private unnamed_addr constant [21 x i8] c"kotlin/reflect/KType\00", align 16
@.tmr.1237 = private unnamed_addr constant [30 x i8] c"kotlin/reflect/KTypeParameter\00", align 16
@.tmr.1238 = private unnamed_addr constant [31 x i8] c"kotlin/reflect/KTypeProjection\00", align 16
@.tmr.1239 = private unnamed_addr constant [41 x i8] c"kotlin/reflect/KTypeProjection$Companion\00", align 16
@.tmr.1240 = private unnamed_addr constant [25 x i8] c"kotlin/reflect/KVariance\00", align 16
@.tmr.1241 = private unnamed_addr constant [27 x i8] c"kotlin/reflect/KVisibility\00", align 16
@.tmr.1242 = private unnamed_addr constant [42 x i8] c"kotlin/jvm/internal/markers/KMappedMarker\00", align 16
@.tmr.1243 = private unnamed_addr constant [31 x i8] c"kotlin/jvm/functions/Function0\00", align 16
@.tmr.1244 = private unnamed_addr constant [31 x i8] c"kotlin/jvm/functions/Function1\00", align 16
@.tmr.1245 = private unnamed_addr constant [31 x i8] c"kotlin/jvm/functions/Function2\00", align 16
@.tmr.1246 = private unnamed_addr constant [25 x i8] c"kotlin/enums/EnumEntries\00", align 16
@.tmr.1247 = private unnamed_addr constant [31 x i8] c"kotlin/coroutines/Continuation\00", align 16
@.tmr.1248 = private unnamed_addr constant [39 x i8] c"kotlin/coroutines/CoroutineContext$Key\00", align 16
@.tmr.1249 = private unnamed_addr constant [35 x i8] c"kotlin/coroutines/CoroutineContext\00", align 16
@.tmr.1250 = private unnamed_addr constant [38 x i8] c"androidx/viewpager2/widget/ViewPager2\00", align 16
@.tmr.1251 = private unnamed_addr constant [59 x i8] c"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback\00", align 16
@.tmr.1252 = private unnamed_addr constant [54 x i8] c"androidx/viewpager2/widget/ViewPager2$PageTransformer\00", align 16
@.tmr.1253 = private unnamed_addr constant [49 x i8] c"androidx/viewpager2/adapter/FragmentStateAdapter\00", align 16
@.tmr.1254 = private unnamed_addr constant [77 x i8] c"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback\00", align 16
@.tmr.1255 = private unnamed_addr constant [97 x i8] c"androidx/viewpager2/adapter/FragmentStateAdapter$FragmentTransactionCallback$OnPostEventListener\00", align 16
@.tmr.1256 = private unnamed_addr constant [47 x i8] c"androidx/viewpager2/adapter/FragmentViewHolder\00", align 16
@.tmr.1257 = private unnamed_addr constant [39 x i8] c"crc64396a3fe5f8138e3f/KeepAliveService\00", align 16
@.tmr.1258 = private unnamed_addr constant [55 x i8] c"androidx/browser/customtabs/CustomTabColorSchemeParams\00", align 16
@.tmr.1259 = private unnamed_addr constant [45 x i8] c"androidx/browser/customtabs/CustomTabsIntent\00", align 16
@.tmr.1260 = private unnamed_addr constant [53 x i8] c"androidx/browser/customtabs/CustomTabsIntent$Builder\00", align 16
@.tmr.1261 = private unnamed_addr constant [46 x i8] c"androidx/browser/customtabs/CustomTabsSession\00", align 16
@.tmr.1262 = private unnamed_addr constant [61 x i8] c"androidx/browser/customtabs/CustomTabsSession$PendingSession\00", align 16
@.tmr.1263 = private unnamed_addr constant [54 x i8] c"androidx/browser/customtabs/EngagementSignalsCallback\00", align 16
@.tmr.1264 = private unnamed_addr constant [42 x i8] c"androidx/drawerlayout/widget/DrawerLayout\00", align 16
@.tmr.1265 = private unnamed_addr constant [57 x i8] c"androidx/drawerlayout/widget/DrawerLayout$DrawerListener\00", align 16
@.tmr.1266 = private unnamed_addr constant [73 x i8] c"mono/androidx/drawerlayout/widget/DrawerLayout_DrawerListenerImplementor\00", align 16
@.tmr.1267 = private unnamed_addr constant [55 x i8] c"androidx/drawerlayout/widget/DrawerLayout$LayoutParams\00", align 16
@.tmr.1268 = private unnamed_addr constant [36 x i8] c"crc648e35430423bd4943/GLTextureView\00", align 16
@.tmr.1269 = private unnamed_addr constant [46 x i8] c"crc648e35430423bd4943/GLTextureView_LogWriter\00", align 16
@.tmr.1270 = private unnamed_addr constant [35 x i8] c"crc648e35430423bd4943/SKCanvasView\00", align 16
@.tmr.1271 = private unnamed_addr constant [38 x i8] c"crc648e35430423bd4943/SKGLSurfaceView\00", align 16
@.tmr.1272 = private unnamed_addr constant [55 x i8] c"crc648e35430423bd4943/SKGLSurfaceView_InternalRenderer\00", align 16
@.tmr.1273 = private unnamed_addr constant [46 x i8] c"crc648e35430423bd4943/SKGLSurfaceViewRenderer\00", align 16
@.tmr.1274 = private unnamed_addr constant [38 x i8] c"crc648e35430423bd4943/SKGLTextureView\00", align 16
@.tmr.1275 = private unnamed_addr constant [55 x i8] c"crc648e35430423bd4943/SKGLTextureView_InternalRenderer\00", align 16
@.tmr.1276 = private unnamed_addr constant [46 x i8] c"crc648e35430423bd4943/SKGLTextureViewRenderer\00", align 16
@.tmr.1277 = private unnamed_addr constant [36 x i8] c"crc648e35430423bd4943/SKSurfaceView\00", align 16
@.tmr.1278 = private unnamed_addr constant [40 x i8] c"androidx/constraintlayout/core/ArrayRow\00", align 16
@.tmr.1279 = private unnamed_addr constant [58 x i8] c"androidx/constraintlayout/core/ArrayRow$ArrayRowVariables\00", align 16
@.tmr.1280 = private unnamed_addr constant [37 x i8] c"androidx/constraintlayout/core/Cache\00", align 16
@.tmr.1281 = private unnamed_addr constant [44 x i8] c"androidx/constraintlayout/core/LinearSystem\00", align 16
@.tmr.1282 = private unnamed_addr constant [39 x i8] c"androidx/constraintlayout/core/Metrics\00", align 16
@.tmr.1283 = private unnamed_addr constant [46 x i8] c"androidx/constraintlayout/core/SolverVariable\00", align 16
@.tmr.1284 = private unnamed_addr constant [51 x i8] c"androidx/constraintlayout/core/SolverVariable$Type\00", align 16
@.tmr.1285 = private unnamed_addr constant [56 x i8] c"androidx/constraintlayout/core/widgets/ConstraintAnchor\00", align 16
@.tmr.1286 = private unnamed_addr constant [61 x i8] c"androidx/constraintlayout/core/widgets/ConstraintAnchor$Type\00", align 16
@.tmr.1287 = private unnamed_addr constant [56 x i8] c"androidx/constraintlayout/core/widgets/ConstraintWidget\00", align 16
@.tmr.1288 = private unnamed_addr constant [75 x i8] c"androidx/constraintlayout/core/widgets/ConstraintWidget$DimensionBehaviour\00", align 16
@.tmr.1289 = private unnamed_addr constant [65 x i8] c"androidx/constraintlayout/core/widgets/ConstraintWidgetContainer\00", align 16
@.tmr.1290 = private unnamed_addr constant [49 x i8] c"androidx/constraintlayout/core/widgets/Guideline\00", align 16
@.tmr.1291 = private unnamed_addr constant [52 x i8] c"androidx/constraintlayout/core/widgets/HelperWidget\00", align 16
@.tmr.1292 = private unnamed_addr constant [46 x i8] c"androidx/constraintlayout/core/widgets/Helper\00", align 16
@.tmr.1293 = private unnamed_addr constant [55 x i8] c"androidx/constraintlayout/core/widgets/WidgetContainer\00", align 16
@.tmr.1294 = private unnamed_addr constant [61 x i8] c"androidx/constraintlayout/core/widgets/analyzer/BasicMeasure\00", align 16
@.tmr.1295 = private unnamed_addr constant [69 x i8] c"androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measure\00", align 16
@.tmr.1296 = private unnamed_addr constant [70 x i8] c"androidx/constraintlayout/core/widgets/analyzer/BasicMeasure$Measurer\00", align 16
@.tmr.1297 = private unnamed_addr constant [57 x i8] c"androidx/constraintlayout/core/widgets/analyzer/ChainRun\00", align 16
@.tmr.1298 = private unnamed_addr constant [64 x i8] c"androidx/constraintlayout/core/widgets/analyzer/DependencyGraph\00", align 16
@.tmr.1299 = private unnamed_addr constant [63 x i8] c"androidx/constraintlayout/core/widgets/analyzer/DependencyNode\00", align 16
@.tmr.1300 = private unnamed_addr constant [68 x i8] c"androidx/constraintlayout/core/widgets/analyzer/HorizontalWidgetRun\00", align 16
@.tmr.1301 = private unnamed_addr constant [59 x i8] c"androidx/constraintlayout/core/widgets/analyzer/Dependency\00", align 16
@.tmr.1302 = private unnamed_addr constant [66 x i8] c"androidx/constraintlayout/core/widgets/analyzer/VerticalWidgetRun\00", align 16
@.tmr.1303 = private unnamed_addr constant [60 x i8] c"androidx/constraintlayout/core/widgets/analyzer/WidgetGroup\00", align 16
@.tmr.1304 = private unnamed_addr constant [58 x i8] c"androidx/constraintlayout/core/widgets/analyzer/WidgetRun\00", align 16
@.tmr.1305 = private unnamed_addr constant [66 x i8] c"androidx/constraintlayout/core/widgets/analyzer/WidgetRun$RunType\00", align 16
@.tmr.1306 = private unnamed_addr constant [49 x i8] c"androidx/constraintlayout/core/state/CorePixelDp\00", align 16
@.tmr.1307 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/core/state/Interpolator\00", align 16
@.tmr.1308 = private unnamed_addr constant [48 x i8] c"androidx/constraintlayout/core/state/Transition\00", align 16
@.tmr.1309 = private unnamed_addr constant [60 x i8] c"androidx/constraintlayout/core/state/Transition$WidgetState\00", align 16
@.tmr.1310 = private unnamed_addr constant [49 x i8] c"androidx/constraintlayout/core/state/WidgetFrame\00", align 16
@.tmr.1311 = private unnamed_addr constant [46 x i8] c"androidx/constraintlayout/core/parser/CLArray\00", align 16
@.tmr.1312 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/core/parser/CLContainer\00", align 16
@.tmr.1313 = private unnamed_addr constant [48 x i8] c"androidx/constraintlayout/core/parser/CLElement\00", align 16
@.tmr.1314 = private unnamed_addr constant [47 x i8] c"androidx/constraintlayout/core/parser/CLObject\00", align 16
@.tmr.1315 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/core/motion/CustomAttribute\00", align 16
@.tmr.1316 = private unnamed_addr constant [68 x i8] c"androidx/constraintlayout/core/motion/CustomAttribute$AttributeType\00", align 16
@.tmr.1317 = private unnamed_addr constant [53 x i8] c"androidx/constraintlayout/core/motion/CustomVariable\00", align 16
@.tmr.1318 = private unnamed_addr constant [45 x i8] c"androidx/constraintlayout/core/motion/Motion\00", align 16
@.tmr.1319 = private unnamed_addr constant [50 x i8] c"androidx/constraintlayout/core/motion/MotionPaths\00", align 16
@.tmr.1320 = private unnamed_addr constant [51 x i8] c"androidx/constraintlayout/core/motion/MotionWidget\00", align 16
@.tmr.1321 = private unnamed_addr constant [53 x i8] c"androidx/constraintlayout/core/motion/utils/CurveFit\00", align 16
@.tmr.1322 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/core/motion/utils/FloatRect\00", align 16
@.tmr.1323 = private unnamed_addr constant [56 x i8] c"androidx/constraintlayout/core/motion/utils/TypedValues\00", align 16
@.tmr.1324 = private unnamed_addr constant [53 x i8] c"androidx/constraintlayout/core/motion/utils/KeyCache\00", align 16
@.tmr.1325 = private unnamed_addr constant [58 x i8] c"androidx/constraintlayout/core/motion/utils/KeyFrameArray\00", align 16
@.tmr.1326 = private unnamed_addr constant [70 x i8] c"androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomArray\00", align 16
@.tmr.1327 = private unnamed_addr constant [68 x i8] c"androidx/constraintlayout/core/motion/utils/KeyFrameArray$CustomVar\00", align 16
@.tmr.1328 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/core/motion/utils/SplineSet\00", align 16
@.tmr.1329 = private unnamed_addr constant [56 x i8] c"androidx/constraintlayout/core/motion/utils/TypedBundle\00", align 16
@.tmr.1330 = private unnamed_addr constant [54 x i8] c"androidx/constraintlayout/core/motion/utils/ViewState\00", align 16
@.tmr.1331 = private unnamed_addr constant [52 x i8] c"androidx/constraintlayout/core/motion/key/MotionKey\00", align 16
@.tmr.1332 = private unnamed_addr constant [60 x i8] c"androidx/constraintlayout/core/motion/key/MotionKeyPosition\00", align 16

;TypeMapModule
@.TypeMapModule.0_assembly_name = private unnamed_addr constant [26 x i8] c"Xamarin.AndroidX.Activity\00", align 16
@.TypeMapModule.1_assembly_name = private unnamed_addr constant [37 x i8] c"Xamarin.AndroidX.Navigation.Fragment\00", align 16
@.TypeMapModule.2_assembly_name = private unnamed_addr constant [43 x i8] c"Xamarin.AndroidX.Navigation.Common.Android\00", align 16
@.TypeMapModule.3_assembly_name = private unnamed_addr constant [36 x i8] c"Xamarin.AndroidX.SwipeRefreshLayout\00", align 16
@.TypeMapModule.4_assembly_name = private unnamed_addr constant [31 x i8] c"Xamarin.AndroidX.Navigation.UI\00", align 16
@.TypeMapModule.5_assembly_name = private unnamed_addr constant [31 x i8] c"Xamarin.AndroidX.CursorAdapter\00", align 16
@.TypeMapModule.6_assembly_name = private unnamed_addr constant [45 x i8] c"Xamarin.AndroidX.Lifecycle.ViewModel.Android\00", align 16
@.TypeMapModule.7_assembly_name = private unnamed_addr constant [26 x i8] c"Xamarin.AndroidX.CardView\00", align 16
@.TypeMapModule.8_assembly_name = private unnamed_addr constant [13 x i8] c"Mono.Android\00", align 1
@.TypeMapModule.9_assembly_name = private unnamed_addr constant [34 x i8] c"Xamarin.AndroidX.ConstraintLayout\00", align 16
@.TypeMapModule.10_assembly_name = private unnamed_addr constant [24 x i8] c"Microsoft.Maui.Graphics\00", align 16
@.TypeMapModule.11_assembly_name = private unnamed_addr constant [26 x i8] c"Microsoft.Maui.Essentials\00", align 16
@.TypeMapModule.12_assembly_name = private unnamed_addr constant [24 x i8] c"Xamarin.AndroidX.Loader\00", align 16
@.TypeMapModule.13_assembly_name = private unnamed_addr constant [41 x i8] c"Xamarin.AndroidX.Lifecycle.LiveData.Core\00", align 16
@.TypeMapModule.14_assembly_name = private unnamed_addr constant [44 x i8] c"Xamarin.AndroidX.Navigation.Runtime.Android\00", align 16
@.TypeMapModule.15_assembly_name = private unnamed_addr constant [28 x i8] c"Xamarin.AndroidX.CustomView\00", align 16
@.TypeMapModule.16_assembly_name = private unnamed_addr constant [19 x i8] c"Nalu.Maui.TaskFlow\00", align 16
@.TypeMapModule.17_assembly_name = private unnamed_addr constant [22 x i8] c"Xamarin.AndroidX.Core\00", align 16
@.TypeMapModule.18_assembly_name = private unnamed_addr constant [26 x i8] c"SkiaSharp.Views.Maui.Core\00", align 16
@.TypeMapModule.19_assembly_name = private unnamed_addr constant [27 x i8] c"Xamarin.AndroidX.AppCompat\00", align 16
@.TypeMapModule.20_assembly_name = private unnamed_addr constant [15 x i8] c"Microsoft.Maui\00", align 1
@.TypeMapModule.21_assembly_name = private unnamed_addr constant [27 x i8] c"Xamarin.AndroidX.ViewPager\00", align 16
@.TypeMapModule.22_assembly_name = private unnamed_addr constant [35 x i8] c"Xamarin.AndroidX.CoordinatorLayout\00", align 16
@.TypeMapModule.23_assembly_name = private unnamed_addr constant [32 x i8] c"Xamarin.Google.Android.Material\00", align 16
@.TypeMapModule.24_assembly_name = private unnamed_addr constant [21 x i8] c"Nalu.Maui.Navigation\00", align 16
@.TypeMapModule.25_assembly_name = private unnamed_addr constant [24 x i8] c"Nalu.Maui.VirtualScroll\00", align 16
@.TypeMapModule.26_assembly_name = private unnamed_addr constant [38 x i8] c"Xamarin.AndroidX.Lifecycle.Common.Jvm\00", align 16
@.TypeMapModule.27_assembly_name = private unnamed_addr constant [36 x i8] c"Xamarin.KotlinX.Coroutines.Core.Jvm\00", align 16
@.TypeMapModule.28_assembly_name = private unnamed_addr constant [39 x i8] c"Xamarin.KotlinX.Serialization.Core.Jvm\00", align 16
@.TypeMapModule.29_assembly_name = private unnamed_addr constant [13 x i8] c"Java.Interop\00", align 1
@.TypeMapModule.30_assembly_name = private unnamed_addr constant [55 x i8] c"Xamarin.AndroidX.Lifecycle.ViewModelSavedState.Android\00", align 16
@.TypeMapModule.31_assembly_name = private unnamed_addr constant [30 x i8] c"Xamarin.AndroidX.RecyclerView\00", align 16
@.TypeMapModule.32_assembly_name = private unnamed_addr constant [26 x i8] c"Xamarin.AndroidX.Fragment\00", align 16
@.TypeMapModule.33_assembly_name = private unnamed_addr constant [32 x i8] c"Xamarin.AndroidX.Collection.Jvm\00", align 16
@.TypeMapModule.34_assembly_name = private unnamed_addr constant [18 x i8] c"Nalu.Maui.Layouts\00", align 16
@.TypeMapModule.35_assembly_name = private unnamed_addr constant [24 x i8] c"Microsoft.Maui.Controls\00", align 16
@.TypeMapModule.36_assembly_name = private unnamed_addr constant [47 x i8] c"Xamarin.AndroidX.SavedState.SavedState.Android\00", align 16
@.TypeMapModule.37_assembly_name = private unnamed_addr constant [46 x i8] c"Xamarin.AndroidX.AppCompat.AppCompatResources\00", align 16
@.TypeMapModule.38_assembly_name = private unnamed_addr constant [22 x i8] c"Xamarin.Kotlin.StdLib\00", align 16
@.TypeMapModule.39_assembly_name = private unnamed_addr constant [28 x i8] c"Xamarin.AndroidX.ViewPager2\00", align 16
@.TypeMapModule.40_assembly_name = private unnamed_addr constant [25 x i8] c"Xamarin.AndroidX.Browser\00", align 16
@.TypeMapModule.41_assembly_name = private unnamed_addr constant [30 x i8] c"Xamarin.AndroidX.DrawerLayout\00", align 16
@.TypeMapModule.42_assembly_name = private unnamed_addr constant [24 x i8] c"SkiaSharp.Views.Android\00", align 16
@.TypeMapModule.43_assembly_name = private unnamed_addr constant [39 x i8] c"Xamarin.AndroidX.ConstraintLayout.Core\00", align 16

; Metadata
!llvm.module.flags = !{!0, !1}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!".NET for Android remotes/origin/release/10.0.1xx @ e1d3646df9cb50b2a0924f5b67fa78f9750ae489"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
