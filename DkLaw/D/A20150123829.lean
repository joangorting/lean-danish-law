import DkLaw.Basic

namespace DkLaw.D.A20150123829
open DkLaw

def law : Law :=
  ⟨"A20150123829", "/eli/lta/2015/1238", "LBKH",
   "Bekendtgørelse af lov om forældelse af fordringer (forældelsesloven)", "Forældelsesloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 7, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf)) "2 a" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 5, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 a", "2", 0⟩, ⟨"§ 3, stk. 3", "2 a", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 8", "25", 5⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 9", "3", 3⟩, ⟨"§ 14, stk. 2", "3", 3⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 19, stk. 1", "19", 2⟩, ⟨"§ 19, stk. 1", "19", 3⟩, ⟨"§ 19, stk. 1", "19", 4⟩, ⟨"§ 19, stk. 1", "19", 5⟩, ⟨"§ 19, stk. 1", "19", 6⟩, ⟨"§ 19, stk. 3", "16", 0⟩, ⟨"§ 19, stk. 5", "17", 1⟩, ⟨"§ 19, stk. 6", "18", 1⟩, ⟨"§ 19, stk. 6", "18", 2⟩, ⟨"§ 19, stk. 6", "18", 3⟩, ⟨"§ 19, stk. 6", "18", 4⟩, ⟨"§ 19, stk. 7", "5", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 3", "18", 0⟩, ⟨"§ 20, stk. 4", "17", 3⟩, ⟨"§ 20, stk. 4", "17", 1⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "21", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 29, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 2", "3", 3⟩, ⟨"§ 30, stk. 4", "26", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150123829
