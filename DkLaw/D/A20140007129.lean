import DkLaw.Basic

namespace DkLaw.D.A20140007129
open DkLaw

def law : Law :=
  ⟨"A20140007129", "/eli/lta/2014/71", "LBKH",
   "Bekendtgørelse af lov om skibsmåling", "Skibsmålingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node .leaf "10 b" ⟨"active", 3, []⟩ .leaf)) "10 c" ⟨"active", 2, []⟩ (.node (.node .leaf "11" ⟨"active", 3, []⟩ .leaf) "12" ⟨"repealed", 0, []⟩ (.node .leaf "13" ⟨"active", 3, []⟩ .leaf))) "14" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "13", 2⟩, ⟨"§ 2, stk. 1", "13", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 4", "4", 0⟩, ⟨"§ 10, stk. 4", "5", 0⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 11, stk. 1", "5", 3⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140007129
