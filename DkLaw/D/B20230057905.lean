import DkLaw.Basic

namespace DkLaw.D.B20230057905
open DkLaw

def law : Law :=
  ⟨"B20230057905", "/eli/lta/2023/579", "BEKH",
   "Bekendtgørelse om autorisation til installering, eftersyn, kontrol og reparation af takografer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "6", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "2", 2⟩, ⟨"§ 7", "2", 2⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 4", "4", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 16, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 1", "18", 1⟩, ⟨"§ 20, stk. 1", "18", 2⟩, ⟨"§ 20, stk. 1", "19", 3⟩, ⟨"§ 20, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "18", 2⟩, ⟨"§ 20, stk. 2", "19", 3⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 22", "12", 0⟩, ⟨"§ 22", "15", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 26, stk. 2", "2", 1⟩, ⟨"§ 26, stk. 2", "5", 4⟩, ⟨"§ 26, stk. 2", "10", 2⟩, ⟨"§ 26, stk. 2", "10", 3⟩, ⟨"§ 26, stk. 2", "10", 4⟩, ⟨"§ 26, stk. 2", "10", 5⟩, ⟨"§ 26, stk. 2", "11", 0⟩, ⟨"§ 26, stk. 2", "20", 2⟩, ⟨"§ 26, stk. 2", "20", 3⟩, ⟨"§ 26, stk. 2", "20", 4⟩, ⟨"§ 26, stk. 2", "20", 5⟩, ⟨"§ 26, stk. 2", "20", 6⟩, ⟨"§ 26, stk. 2", "21", 2⟩, ⟨"§ 26, stk. 2", "29", 5⟩, ⟨"§ 26, stk. 2", "30", 3⟩, ⟨"§ 26, stk. 2", "31", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 5", "29", 4⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 31, stk. 3", "31", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230057905
