import DkLaw.Basic

namespace DkLaw.D.B20240143405
open DkLaw

def law : Law :=
  ⟨"B20240143405", "/eli/lta/2024/1434", "BEKH",
   "Bekendtgørelse om indstilling af forskningsaktive medlemmer til de regionale videnskabsetiske komiteer og vederlag til medlemmer af de regionale videnskabsetiske komiteer", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "2", 3⟩, ⟨"§ 2, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240143405
