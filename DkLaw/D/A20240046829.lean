import DkLaw.Basic

namespace DkLaw.D.A20240046829
open DkLaw

def law : Law :=
  ⟨"A20240046829", "/eli/lta/2024/468", "LBKH",
   "Bekendtgørelse af lov om gebyrer og morarenter vedrørende visse ydelser, der opkræves af regioner og kommuner, og om opkrævning af ejendomsbidrag (gebyrloven)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "2 a" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240046829
