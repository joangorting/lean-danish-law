import DkLaw.Basic

namespace DkLaw.D.B20040097305
open DkLaw

def law : Law :=
  ⟨"B20040097305", "/eli/lta/2004/973", "BEKH",
   "Bekendtgørelse vedrørende oplysning om fortrydelsesret i henhold til lov om forsikringsaftaler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040097305
