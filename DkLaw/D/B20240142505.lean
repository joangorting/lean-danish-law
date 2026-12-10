import DkLaw.Basic

namespace DkLaw.D.B20240142505
open DkLaw

def law : Law :=
  ⟨"B20240142505", "/eli/lta/2024/1425", "BEKH",
   "Bekendtgørelse om tilladelse til at drive tjenesteydelsesvirksomhed i Danmark for visse forsikringsselskaber med hovedsæde i Det Forenede Kongerige", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240142505
