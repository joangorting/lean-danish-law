import DkLaw.Basic

namespace DkLaw.D.B20150150905
open DkLaw

def law : Law :=
  ⟨"B20150150905", "/eli/lta/2015/1509", "BEKH",
   "Bekendtgørelse om opdræt af strudsefugle", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "1", 1⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "3", 1⟩, ⟨"§ 20, stk. 1", "3", 2⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 1", "4", 3⟩, ⟨"§ 20, stk. 1", "4", 4⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "11", 1⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "14", 1⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150150905
