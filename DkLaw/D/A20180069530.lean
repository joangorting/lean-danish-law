import DkLaw.Basic

namespace DkLaw.D.A20180069530
open DkLaw

def law : Law :=
  ⟨"A20180069530", "/eli/lta/2018/695", "LOVH",
   "Tatoveringslov", "Tatoveringsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 3", "7", 0⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 1", "4", 2⟩, ⟨"§ 17, stk. 1", "7", 1⟩, ⟨"§ 17, stk. 1", "7", 2⟩, ⟨"§ 17, stk. 1", "8", 1⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 1", "11", 2⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 18, stk. 2", "7", 2⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 2", "7", 1⟩, ⟨"§ 19, stk. 2", "8", 1⟩, ⟨"§ 19, stk. 2", "9", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "7", 1⟩, ⟨"§ 19, stk. 3", "8", 1⟩, ⟨"§ 19, stk. 3", "9", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "7", 1⟩, ⟨"§ 19, stk. 4", "8", 1⟩, ⟨"§ 19, stk. 4", "9", 0⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 5", "7", 1⟩, ⟨"§ 19, stk. 5", "8", 1⟩, ⟨"§ 19, stk. 5", "9", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180069530
