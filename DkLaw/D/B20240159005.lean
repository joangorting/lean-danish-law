import DkLaw.Basic

namespace DkLaw.D.B20240159005
open DkLaw

def law : Law :=
  ⟨"B20240159005", "/eli/lta/2024/1590", "BEKH",
   "Bekendtgørelse om genforsikringsordning under Danmarks Grønne Fremtidsfond", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240159005
