import DkLaw.Basic

namespace DkLaw.D.B19970093305
open DkLaw

def law : Law :=
  ⟨"B19970093305", "/eli/lta/1997/933", "BEKH",
   "Bekendtgørelse om adgang til ground handling-markedet i danske lufthavne(* 1)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "30", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 2", "5", 2⟩, ⟨"§ 9, stk. 2", "5", 3⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "9", 1⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 13, stk. 2", "18", 0⟩, ⟨"§ 14, stk. 1", "18", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 16", "18", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17", "9", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "8", 3⟩, ⟨"§ 24", "9", 0⟩, ⟨"§ 24", "11", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27", "12", 0⟩, ⟨"§ 27", "16", 0⟩, ⟨"§ 27", "17", 0⟩, ⟨"§ 27", "18", 0⟩, ⟨"§ 27", "20", 0⟩, ⟨"§ 27", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970093305
