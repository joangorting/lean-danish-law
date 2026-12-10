import DkLaw.Basic

namespace DkLaw.D.B19850053605
open DkLaw

def law : Law :=
  ⟨"B19850053605", "/eli/lta/1985/536", "BEKH",
   "Bekendtgørelse om tjenestefrihed og lønafkortning for tjenestemænd, der varetager ombud o.lign. (Ombudsbekendtgørelsen) (* 1) (* 2)", "Ombudsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "6", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "4", 3⟩, ⟨"§ 7, stk. 5", "3", 2⟩, ⟨"§ 8, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19850053605
