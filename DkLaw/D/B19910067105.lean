import DkLaw.Basic

namespace DkLaw.D.B19910067105
open DkLaw

def law : Law :=
  ⟨"B19910067105", "/eli/lta/1991/671", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved indeholdelse i løn m.v. for beløb svarende til ubetalte arbejdsskadeforsikringspræmier samt visse ubetalte arbejdsgiverbidrag", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "5", 4⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910067105
