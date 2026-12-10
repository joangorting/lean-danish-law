import DkLaw.Basic

namespace DkLaw.D.B20090124605
open DkLaw

def law : Law :=
  ⟨"B20090124605", "/eli/lta/2009/1246", "BEKH",
   "Bekendtgørelse om Meddelelser fra Søfartsstyrelsen A, teknisk forskrift om arbejdsmiljø i skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 8", "1", 3⟩, ⟨"§ 8", "1", 4⟩, ⟨"§ 8", "1", 5⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090124605
