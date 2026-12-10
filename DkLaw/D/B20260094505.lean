import DkLaw.Basic

namespace DkLaw.D.B20260094505
open DkLaw

def law : Law :=
  ⟨"B20260094505", "/eli/lta/2026/945", "BEKH",
   "Bekendtgørelse for Grønland om særlige bestemmelser for tilrettelæggelsen af den offentlige kontrol med animalske fødevarer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 11, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "19", 0⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 7", "19", 0⟩, ⟨"§ 9", "60", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 4", "§ 19", "missing_para"⟩, ⟨"§ 5, stk. 7", "§ 19", "missing_para"⟩, ⟨"§ 9", "§ 60", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260094505
