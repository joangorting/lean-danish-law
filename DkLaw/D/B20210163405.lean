import DkLaw.Basic

namespace DkLaw.D.B20210163405
open DkLaw

def law : Law :=
  ⟨"B20210163405", "/eli/lta/2021/1634", "BEKH",
   "Bekendtgørelse om tekniske krav og forskrifter for tinglysningssystemet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 5, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 12, stk. 2", "12", 3⟩, ⟨"§ 13, stk. 1", "12", 2⟩, ⟨"§ 14", "12", 2⟩, ⟨"§ 20, stk. 2", "24", 0⟩, ⟨"§ 20, stk. 2", "5", 0⟩, ⟨"§ 20, stk. 2", "8", 0⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 3⟩, ⟨"§ 28, stk. 1", "19", 0⟩, ⟨"§ 29, stk. 2", "24", 1⟩, ⟨"§ 29, stk. 2", "24", 2⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 35", "31", 0⟩, ⟨"§ 37, stk. 2", "34", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210163405
