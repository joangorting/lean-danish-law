import DkLaw.Basic

namespace DkLaw.D.A20070079029
open DkLaw

def law : Law :=
  ⟨"A20070079029", "/eli/lta/2007/790", "LBKH",
   "Bekendtgørelse af lov om kolonihaver", "Kolonihaveloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13 a" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 3", "11", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 13 a, stk. 2", "13 a", 1⟩, ⟨"§ 13 a, stk. 3", "13 a", 1⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 17, stk. 1", "13 a", 0⟩, ⟨"§ 17, stk. 1", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17, stk. 1", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070079029
