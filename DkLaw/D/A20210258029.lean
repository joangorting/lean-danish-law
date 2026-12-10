import DkLaw.Basic

namespace DkLaw.D.A20210258029
open DkLaw

def law : Law :=
  ⟨"A20210258029", "/eli/lta/2021/2580", "LBKH",
   "Bekendtgørelse af lov om klima", "Klimaloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 1⟩, ⟨"§ 5, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 3", "1", 1⟩, ⟨"§ 7, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 6", "10", 2⟩, ⟨"§ 12, stk. 3", "4", 1⟩, ⟨"§ 12, stk. 4", "4", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210258029
