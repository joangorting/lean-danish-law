import DkLaw.Basic

namespace DkLaw.D.A20190077029
open DkLaw

def law : Law :=
  ⟨"A20190077029", "/eli/lta/2019/770", "LBKH",
   "Bekendtgørelse af lov om bevarelse af ret til ægtefællepension ved separation og skilsmisse", "Ægtefællepensionsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 3", "3", 0⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190077029
