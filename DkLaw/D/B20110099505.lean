import DkLaw.Basic

namespace DkLaw.D.B20110099505
open DkLaw

def law : Law :=
  ⟨"B20110099505", "/eli/lta/2011/995", "BEKH",
   "Bekendtgørelse for Grønland vedrørende oplysning om fortrydelsesret i henhold til lov om visse forbrugeraftaler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110099505
