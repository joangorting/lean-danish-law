import DkLaw.Basic

namespace DkLaw.D.B19940051505
open DkLaw

def law : Law :=
  ⟨"B19940051505", "/eli/lta/1994/515", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved indeholdelse i løn for skyldige afgifts- og rentebeløb, afgiftsforhøjelser samt gebyrer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940051505
