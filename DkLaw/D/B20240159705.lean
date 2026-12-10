import DkLaw.Basic

namespace DkLaw.D.B20240159705
open DkLaw

def law : Law :=
  ⟨"B20240159705", "/eli/lta/2024/1597", "BEKH",
   "Bekendtgørelse for Grønland om advokater, der kan beskikkes i sager efter § 339 c i retsplejelov for Grønland om fravigelse af forsvarerens og sigtedes ret til aktindsigt", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240159705
