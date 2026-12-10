import DkLaw.Basic

namespace DkLaw.D.B20080060005
open DkLaw

def law : Law :=
  ⟨"B20080060005", "/eli/lta/2008/600", "BEKH",
   "Bekendtgørelse for Grønland om udstedelse af certifikater for dyr og animalske produkter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 5⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080060005
