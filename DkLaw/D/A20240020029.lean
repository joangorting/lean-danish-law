import DkLaw.Basic

namespace DkLaw.D.A20240020029
open DkLaw

def law : Law :=
  ⟨"A20240020029", "/eli/lta/2024/200", "LBKH",
   "Bekendtgørelse af lov om etablering og benyttelse af en rørledning til transport af råolie og kondensat", "Rørledningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "2 a" ⟨"active", 4, []⟩ .leaf) "2 b" ⟨"active", 2, []⟩ .leaf)) "2 c" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "3 a" ⟨"active", 2, []⟩ .leaf) "3 b" ⟨"active", 2, []⟩ (.node (.node .leaf "3 c" ⟨"active", 6, []⟩ .leaf) "3 d" ⟨"active", 4, []⟩ .leaf))) "3 e" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "3 f" ⟨"active", 1, []⟩ .leaf) "3 g" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "4 a" ⟨"active", 3, []⟩ .leaf) "4 b" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5 a" ⟨"active", 6, []⟩ .leaf) "5 b" ⟨"active", 2, []⟩ .leaf) "5 c" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2 a", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "1", 1⟩, ⟨"§ 2 a, stk. 1", "1", 2⟩, ⟨"§ 2 a, stk. 3", "1", 2⟩, ⟨"§ 2 a, stk. 4", "1", 2⟩, ⟨"§ 2 b, stk. 1", "3 c", 3⟩, ⟨"§ 2 b, stk. 2", "3 c", 1⟩, ⟨"§ 2 c, stk. 1", "1", 1⟩, ⟨"§ 2 c, stk. 1", "1", 2⟩, ⟨"§ 2 c, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 3 c, stk. 1", "3 c", 2⟩, ⟨"§ 3 c, stk. 3", "3 c", 1⟩, ⟨"§ 3 c, stk. 6", "1", 2⟩, ⟨"§ 3 d, stk. 1", "1", 1⟩, ⟨"§ 3 d, stk. 2", "1", 1⟩, ⟨"§ 3 d, stk. 2", "1", 2⟩, ⟨"§ 3 d, stk. 3", "1", 1⟩, ⟨"§ 3 d, stk. 3", "1", 2⟩, ⟨"§ 3 d, stk. 4", "3 d", 1⟩, ⟨"§ 3 d, stk. 4", "3 d", 3⟩, ⟨"§ 3 e, stk. 1", "1", 1⟩, ⟨"§ 3 e, stk. 2", "3 e", 1⟩, ⟨"§ 3 f", "3 d", 1⟩, ⟨"§ 3 f", "3 d", 3⟩, ⟨"§ 5 a, stk. 3", "3 d", 1⟩, ⟨"§ 5 a, stk. 3", "3 d", 3⟩, ⟨"§ 5 a, stk. 3", "3 g", 0⟩, ⟨"§ 5 a, stk. 3", "3 f", 0⟩, ⟨"§ 5 a, stk. 5", "2", 3⟩, ⟨"§ 5 a, stk. 5", "2", 4⟩, ⟨"§ 5 a, stk. 5", "6", 2⟩, ⟨"§ 5 b, stk. 1", "5 a", 0⟩, ⟨"§ 5 b, stk. 2", "5 a", 0⟩, ⟨"§ 5 c, stk. 1", "2", 5⟩, ⟨"§ 5 c, stk. 1", "2", 6⟩, ⟨"§ 5 c, stk. 1", "2 a", 1⟩, ⟨"§ 5 c, stk. 1", "3 b", 0⟩, ⟨"§ 5 c, stk. 1", "3 d", 2⟩, ⟨"§ 5 c, stk. 1", "3 d", 4⟩, ⟨"§ 5 c, stk. 1", "3 g", 0⟩, ⟨"§ 5 c, stk. 1", "2 c", 2⟩, ⟨"§ 5 c, stk. 1", "4 b", 0⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 2", "2", 3⟩, ⟨"§ 6, stk. 2", "2", 4⟩, ⟨"§ 6, stk. 2", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 2", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240020029
