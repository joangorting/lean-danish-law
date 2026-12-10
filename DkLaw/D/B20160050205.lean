import DkLaw.Basic

namespace DkLaw.D.B20160050205
open DkLaw

def law : Law :=
  ⟨"B20160050205", "/eli/lta/2016/502", "BEKH",
   "Bekendtgørelse om uddannelsen til professionsbachelor i ernæring og sundhed", "Ernæring og Sundhed",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160050205
