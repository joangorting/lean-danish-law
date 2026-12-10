import DkLaw.Basic

namespace DkLaw.D.B20200192405
open DkLaw

def law : Law :=
  ⟨"B20200192405", "/eli/lta/2020/1924", "BEKH",
   "Bekendtgørelse for Færøerne om en indskyder- og investorgarantiordning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 8, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 7", "8", 0⟩, ⟨"§ 7, stk. 7", "9", 0⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "7", 4⟩, ⟨"§ 8, stk. 2", "9", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 2", "7", 4⟩, ⟨"§ 9, stk. 2", "7", 3⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "7", 4⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 3", "7", 4⟩, ⟨"§ 12, stk. 1", "11", 3⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 6", "15", 0⟩, ⟨"§ 17, stk. 1", "1", 1⟩, ⟨"§ 17, stk. 1", "15", 4⟩, ⟨"§ 18", "15", 0⟩, ⟨"§ 19, stk. 1", "1", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "1", 1⟩, ⟨"§ 19, stk. 3", "2", 0⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200192405
