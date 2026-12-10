import DkLaw.Basic

namespace DkLaw.D.B20070134605
open DkLaw

def law : Law :=
  ⟨"B20070134605", "/eli/lta/2007/1346", "BEKH",
   "Bekendtgørelse for Grønland om fremstilling af fiskemel, fiskeolie, tørfisk og ferske fiskeprodukter, som ikke er bestemt til konsum", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 9, stk. 6", "22", 0⟩, ⟨"§ 10", "6", 3⟩, ⟨"§ 10", "9", 3⟩, ⟨"§ 10", "9", 4⟩, ⟨"§ 10", "9", 5⟩, ⟨"§ 18", "2", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 3", "18", 0⟩, ⟨"§ 21", "18", 0⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 22", "9", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 22", "17", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 27", "9", 6⟩, ⟨"§ 27", "22", 0⟩, ⟨"§ 27", "24", 0⟩, ⟨"§ 28, stk. 1", "2", 0⟩, ⟨"§ 28, stk. 1", "4", 2⟩, ⟨"§ 28, stk. 1", "4", 3⟩, ⟨"§ 28, stk. 1", "5", 1⟩, ⟨"§ 28, stk. 1", "5", 2⟩, ⟨"§ 28, stk. 1", "5", 3⟩, ⟨"§ 28, stk. 1", "6", 0⟩, ⟨"§ 28, stk. 1", "9", 0⟩, ⟨"§ 28, stk. 1", "11", 0⟩, ⟨"§ 28, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070134605
