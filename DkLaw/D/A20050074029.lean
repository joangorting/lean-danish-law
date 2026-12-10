import DkLaw.Basic

namespace DkLaw.D.A20050074029
open DkLaw

def law : Law :=
  ⟨"A20050074029", "/eli/lta/2005/740", "LBKH",
   "Bekendtgørelse af lov om international fuldbyrdelse af straf m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "12 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "5 a" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "62" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "63" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 2", "1", 0⟩, ⟨"§ 15, stk. 3", "2", 0⟩, ⟨"§ 15, stk. 3", "6", 0⟩, ⟨"§ 15, stk. 3", "1", 0⟩, ⟨"§ 15, stk. 3", "3", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 3", "4", 0⟩, ⟨"§ 15, stk. 3", "7", 0⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 3", "3", 2⟩, ⟨"§ 15, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20050074029
