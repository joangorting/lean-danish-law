import DkLaw.Basic

namespace DkLaw.D.B20200203605
open DkLaw

def law : Law :=
  ⟨"B20200203605", "/eli/lta/2020/2036", "BEKH",
   "Bekendtgørelse for Færøerne om advokater, der kan beskikkes i sager efter retsplejelovens § 735 om fravigelse af forsvarerens og sigtedes ret til aktindsigt", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200203605
