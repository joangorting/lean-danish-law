import DkLaw.Basic

namespace DkLaw.D.B20110080505
open DkLaw

def law : Law :=
  ⟨"B20110080505", "/eli/lta/2011/805", "BEKH",
   "Bekendtgørelse om opgørelse for øvre grænse for regionernes indtægter fra kommunal aktivitetsbestemt medfinansiering af sundhedsvæsenet for 2012", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "14 a", 0⟩, ⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 5⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 3", "2", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 3", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 14 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110080505
