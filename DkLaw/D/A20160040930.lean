import DkLaw.Basic

namespace DkLaw.D.A20160040930
open DkLaw

def law : Law :=
  ⟨"A20160040930", "/eli/lta/2016/409", "LOVH",
   "Lov om aktiviteter i det ydre rum", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 3", "9", 0⟩, ⟨"§ 3", "11", 0⟩, ⟨"§ 3", "21", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "13", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 4⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "5", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 2", "16", 0⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "9", 2⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 1", "16", 2⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 3", "10", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160040930
