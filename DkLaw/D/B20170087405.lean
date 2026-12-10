import DkLaw.Basic

namespace DkLaw.D.B20170087405
open DkLaw

def law : Law :=
  ⟨"B20170087405", "/eli/lta/2017/874", "BEKH",
   "Bekendtgørelse om opgørelse for øvre grænse for regionernes indtægter fra kommunal aktivitetsbestemt medfinansiering af sundhedsvæsenet for 2017 mv.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 5⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 3", "2", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 3", "1", 3⟩, ⟨"§ 3", "1", 4⟩, ⟨"§ 3", "1", 5⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170087405
