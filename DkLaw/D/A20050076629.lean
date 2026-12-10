import DkLaw.Basic

namespace DkLaw.D.A20050076629
open DkLaw

def law : Law :=
  ⟨"A20050076629", "/eli/lta/2005/766", "LBKH",
   "Bekendtgørelse af lov om borteblevne", "Borteblevneloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "20" ⟨"active", 3, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 4, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 2", "6", 2⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "18", 1⟩, ⟨"§ 20, stk. 1", "18", 3⟩, ⟨"§ 20, stk. 1", "18", 4⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 24, stk. 1", "2", 0⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 3", "17", 0⟩, ⟨"§ 33, stk. 2", "15", 0⟩, ⟨"§ 33, stk. 2", "2", 0⟩, ⟨"§ 33, stk. 3", "14", 0⟩, ⟨"§ 33, stk. 3", "33", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050076629
