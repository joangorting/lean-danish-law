import DkLaw.Basic

namespace DkLaw.D.B20160033405
open DkLaw

def law : Law :=
  ⟨"B20160033405", "/eli/lta/2016/334", "BEKH",
   "Bekendtgørelse om færdsel mv. på Arresø", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "2", 2⟩, ⟨"§ 11, stk. 1", "2", 3⟩, ⟨"§ 11, stk. 1", "2", 4⟩, ⟨"§ 11, stk. 1", "2", 7⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 1", "3", 3⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "4", 2⟩, ⟨"§ 11, stk. 1", "4", 3⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "2", 2⟩, ⟨"§ 14, stk. 1", "2", 3⟩, ⟨"§ 14, stk. 1", "2", 4⟩, ⟨"§ 14, stk. 1", "2", 5⟩, ⟨"§ 14, stk. 1", "2", 7⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "3", 3⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "5", 2⟩, ⟨"§ 14, stk. 1", "5", 3⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160033405
