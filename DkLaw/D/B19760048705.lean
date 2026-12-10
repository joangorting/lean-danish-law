import DkLaw.Basic

namespace DkLaw.D.B19760048705
open DkLaw

def law : Law :=
  ⟨"B19760048705", "/eli/lta/1976/487", "BEKH",
   "Bekendtgørelse om gennemførelse af den nordiske miljøbeskyttelseskonvention", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19760048705
