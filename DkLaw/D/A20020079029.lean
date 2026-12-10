import DkLaw.Basic

namespace DkLaw.D.A20020079029
open DkLaw

def law : Law :=
  ⟨"A20020079029", "/eli/lta/2002/790", "LBKH",
   "Bekendtgørelse af lov om sundhedsvæsenets centralstyrelse m.v.", "Centralstyrelsesloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "23 a" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23 b" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4 a" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "5 a" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "12", 2⟩, ⟨"§ 4 a, stk. 3", "4 a", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5 a, stk. 1", "5 a", 2⟩, ⟨"§ 5 a, stk. 1", "5 a", 3⟩, ⟨"§ 5 a, stk. 5", "5 a", 1⟩, ⟨"§ 5 a, stk. 5", "5 a", 3⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "5 a", 0⟩, ⟨"§ 6, stk. 1", "5 a", 3⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "15", 0⟩, ⟨"§ 12, stk. 2", "4 a", 3⟩, ⟨"§ 17", "16", 3⟩, ⟨"§ 17", "16", 4⟩, ⟨"§ 22, stk. 2", "12", 2⟩, ⟨"§ 25", "4", 2⟩, ⟨"§ 25", "4", 4⟩, ⟨"§ 25", "19", 2⟩, ⟨"§ 27, stk. 3", "22", 0⟩, ⟨"§ 28, stk. 2", "2", 0⟩, ⟨"§ 28, stk. 2", "4", 0⟩, ⟨"§ 28, stk. 2", "1", 0⟩, ⟨"§ 28, stk. 2", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020079029
