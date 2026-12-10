import DkLaw.Basic

namespace DkLaw.D.A20160008329
open DkLaw

def law : Law :=
  ⟨"A20160008329", "/eli/lta/2016/83", "LBKH",
   "Bekendtgørelse af lov om offentligt hasardspil i turneringsform", "Pokerloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "22 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "25 a" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "13", 1⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 21, stk. 4", "14", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 25", "6", 1⟩, ⟨"§ 26, stk. 1", "2", 0⟩, ⟨"§ 26, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "12", 0⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "15", 1⟩, ⟨"§ 26, stk. 1", "15", 2⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 1", "18", 1⟩, ⟨"§ 26, stk. 1", "18", 2⟩, ⟨"§ 26, stk. 1", "18", 4⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 1", "20", 1⟩, ⟨"§ 26, stk. 1", "21", 0⟩, ⟨"§ 26, stk. 1", "22", 0⟩, ⟨"§ 26, stk. 2", "15", 3⟩, ⟨"§ 26, stk. 3", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160008329
