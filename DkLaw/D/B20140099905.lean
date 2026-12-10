import DkLaw.Basic

namespace DkLaw.D.B20140099905
open DkLaw

def law : Law :=
  ⟨"B20140099905", "/eli/lta/2014/999", "BEKH",
   "Bekendtgørelse om folkeskolens specialpædagogiske bistand til børn, der endnu ikke har påbegyndt skolegangen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10", "4", 3⟩, ⟨"§ 10", "4", 4⟩, ⟨"§ 10", "4", 5⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "3", 4⟩, ⟨"§ 11, stk. 3", "5", 2⟩, ⟨"§ 11, stk. 3", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140099905
