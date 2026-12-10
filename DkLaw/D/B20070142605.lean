import DkLaw.Basic

namespace DkLaw.D.B20070142605
open DkLaw

def law : Law :=
  ⟨"B20070142605", "/eli/lta/2007/1426", "BEKH",
   "Bekendtgørelse om pligtmæssig deltagelse for ejere af et advokatselskab, der ikke er advokater, i en prøve i de regler, der er af særlig betydning for advokaterhvervet (partnerprøven)", "Partnerprøve",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "5", 2⟩, ⟨"§ 6", "5", 3⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070142605
