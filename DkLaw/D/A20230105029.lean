import DkLaw.Basic

namespace DkLaw.D.A20230105029
open DkLaw

def law : Law :=
  ⟨"A20230105029", "/eli/lta/2023/1050", "LBKH",
   "Bekendtgørelse af lov om planter og plantesundhed m.v.", "Planteloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 2⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 5 a, stk. 1", "5", 0⟩, ⟨"§ 5 a, stk. 2", "5 a", 1⟩, ⟨"§ 5 a, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "12", 0⟩, ⟨"§ 13, stk. 5", "22", 3⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 2", "18", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "4", 0⟩, ⟨"§ 22, stk. 3", "5", 0⟩, ⟨"§ 22, stk. 3", "6", 0⟩, ⟨"§ 22, stk. 3", "15", 0⟩, ⟨"§ 22, stk. 3", "19", 0⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "3", 1⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230105029
