import DkLaw.Basic

namespace DkLaw.D.A20170052229
open DkLaw

def law : Law :=
  ⟨"A20170052229", "/eli/lta/2017/522", "LBKH",
   "Bekendtgørelse af lov om tjenestemænd i folkeskolen m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "15 a" ⟨"active", 1, []⟩ (.node .leaf "15 b" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 7", "13", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 5", "1", 0⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 13", "12", 4⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "4", 1⟩, ⟨"§ 14, stk. 2", "15 b", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15 a", "3", 1⟩, ⟨"§ 15 a", "3", 2⟩, ⟨"§ 15 a", "5", 0⟩, ⟨"§ 15 a", "6", 1⟩, ⟨"§ 15 a", "6", 2⟩, ⟨"§ 15 a", "14", 1⟩, ⟨"§ 15 a", "1", 0⟩, ⟨"§ 15 b", "1", 0⟩, ⟨"§ 15 b", "4", 1⟩, ⟨"§ 15 b", "8", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 16, stk. 2", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170052229
