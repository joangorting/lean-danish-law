import DkLaw.Basic

namespace DkLaw.D.B20260083505
open DkLaw

def law : Law :=
  ⟨"B20260083505", "/eli/lta/2026/835", "BEKH",
   "Bekendtgørelse om område til fremskyndelse af vedvarende energi i Energizone Midtthy", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 0⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260083505
