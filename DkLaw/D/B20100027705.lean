import DkLaw.Basic

namespace DkLaw.D.B20100027705
open DkLaw

def law : Law :=
  ⟨"B20100027705", "/eli/lta/2010/277", "BEKH",
   "Bekendtgørelse om kompensation for CO2-afgift af brændsler til elproduktion", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 5, stk. 3", "1", 4⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100027705
