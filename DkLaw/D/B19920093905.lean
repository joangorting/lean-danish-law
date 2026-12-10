import DkLaw.Basic

namespace DkLaw.D.B19920093905
open DkLaw

def law : Law :=
  ⟨"B19920093905", "/eli/lta/1992/939", "BEKH",
   "Bekendtgørelse om beskyttelse af søkabler og undersøiske rørledninger (Kabelbekendtgørelsen)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19920093905
