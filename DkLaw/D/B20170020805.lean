import DkLaw.Basic

namespace DkLaw.D.B20170020805
open DkLaw

def law : Law :=
  ⟨"B20170020805", "/eli/lta/2017/208", "BEKH",
   "Bekendtgørelse for Færøerne om ændring af ansvarsgrænserne i sølovens § 175, stk. 2 og 3", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "175", 2⟩, ⟨"§ 2", "175", 2⟩, ⟨"§ 3", "175", 2⟩, ⟨"§ 4", "175", 2⟩, ⟨"§ 5", "175", 3⟩, ⟨"§ 6", "175", 3⟩, ⟨"§ 7", "175", 3⟩, ⟨"§ 8", "175", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 175", "missing_para"⟩, ⟨"§ 2", "§ 175", "missing_para"⟩, ⟨"§ 3", "§ 175", "missing_para"⟩, ⟨"§ 4", "§ 175", "missing_para"⟩, ⟨"§ 5", "§ 175", "missing_para"⟩, ⟨"§ 6", "§ 175", "missing_para"⟩, ⟨"§ 7", "§ 175", "missing_para"⟩, ⟨"§ 8", "§ 175", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170020805
