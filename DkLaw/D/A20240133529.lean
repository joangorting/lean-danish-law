import DkLaw.Basic

namespace DkLaw.D.A20240133529
open DkLaw

def law : Law :=
  ⟨"A20240133529", "/eli/lta/2024/1335", "LBKH",
   "Bekendtgørelse af lov om Sund & Bælt Holding A/S", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"repealed", 0, []⟩ (.node (.node .leaf "13" ⟨"repealed", 0, []⟩ .leaf) "14" ⟨"repealed", 0, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "17 a" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node (.node .leaf "8 a" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 5", "5", 0⟩, ⟨"§ 10, stk. 5", "7", 0⟩, ⟨"§ 10, stk. 5", "8 a", 0⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 16, stk. 7", "2", 0⟩, ⟨"§ 16, stk. 8", "16", 1⟩, ⟨"§ 16, stk. 8", "16", 2⟩, ⟨"§ 16, stk. 8", "16", 3⟩, ⟨"§ 16, stk. 8", "16", 4⟩, ⟨"§ 16, stk. 8", "16", 5⟩, ⟨"§ 16, stk. 8", "16", 6⟩, ⟨"§ 16, stk. 8", "16", 7⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17 a, stk. 4", "17 a", 1⟩, ⟨"§ 22, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240133529
