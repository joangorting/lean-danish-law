import DkLaw.Basic

namespace DkLaw.D.B20180107205
open DkLaw

def law : Law :=
  ⟨"B20180107205", "/eli/lta/2018/1072", "BEKH",
   "Bekendtgørelse om jagt og regulering ved brug af rovfugle", "Rovfuglejagtbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 8, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 9, stk. 1", "5", 7⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 1", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180107205
