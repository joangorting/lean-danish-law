import DkLaw.Basic

namespace DkLaw.D.B20130011905
open DkLaw

def law : Law :=
  ⟨"B20130011905", "/eli/lta/2013/119", "BEKH",
   "Bekendtgørelse om anvendelse af informations- og kommunikationsteknologi (IKT) i alment byggeri", "IKT-Bekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130011905
