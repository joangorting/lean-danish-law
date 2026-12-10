import DkLaw.Basic

namespace DkLaw.D.B20110038305
open DkLaw

def law : Law :=
  ⟨"B20110038305", "/eli/lta/2011/383", "BEKH",
   "Bekendtgørelse om Teleklagenævnets virksomhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 5", "2", 3⟩, ⟨"§ 3, stk. 5", "2", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110038305
