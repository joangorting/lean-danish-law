import DkLaw.Basic

namespace DkLaw.D.A20260026429
open DkLaw

def law : Law :=
  ⟨"A20260026429", "/eli/lta/2026/264", "LBKH",
   "Bekendtgørelse af lov om markedsføring og besiddelse af lattergas (lattergasloven)", "Lattergasloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node (.node .leaf "10 b" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ .leaf)) "11 a" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "11 b" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "5 a" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ (.node .leaf "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5 a, stk. 1", "3", 1⟩, ⟨"§ 5 a, stk. 2", "5 a", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10 b, stk. 1", "10 a", 0⟩, ⟨"§ 10 b, stk. 2", "10 b", 1⟩, ⟨"§ 10 b, stk. 3", "10 b", 2⟩, ⟨"§ 10 b, stk. 4", "10 b", 1⟩, ⟨"§ 10 b, stk. 5", "10 b", 1⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11 b, stk. 2", "11", 1⟩, ⟨"§ 11 b, stk. 2", "11", 2⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "4 a", 0⟩, ⟨"§ 12, stk. 1", "5 a", 1⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 1", "5 a", 2⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 1", "10 a", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260026429
