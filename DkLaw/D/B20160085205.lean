import DkLaw.Basic

namespace DkLaw.D.B20160085205
open DkLaw

def law : Law :=
  ⟨"B20160085205", "/eli/lta/2016/852", "BEKH",
   "Bekendtgørelse om offentlighedens adgang til at færdes og opholde sig i naturen", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 4", "6", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 15", "13", 1⟩, ⟨"§ 17, stk. 2", "7", 0⟩, ⟨"§ 20, stk. 2", "6", 2⟩, ⟨"§ 20, stk. 2", "6", 3⟩, ⟨"§ 23, stk. 3", "6", 2⟩, ⟨"§ 23, stk. 3", "6", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 1", "29", 1⟩, ⟨"§ 30, stk. 1", "29", 2⟩, ⟨"§ 31, stk. 1", "5", 0⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "17", 2⟩, ⟨"§ 31, stk. 1", "19", 0⟩, ⟨"§ 31, stk. 1", "21", 0⟩, ⟨"§ 31, stk. 1", "23", 0⟩, ⟨"§ 31, stk. 1", "25", 1⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160085205
