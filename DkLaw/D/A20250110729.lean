import DkLaw.Basic

namespace DkLaw.D.A20250110729
open DkLaw

def law : Law :=
  ⟨"A20250110729", "/eli/lta/2025/1107", "LBKH",
   "Bekendtgørelse af lov om private bidrag til politiske partier og offentliggørelse af politiske partiers regnskaber (partiregnskabsloven)", "Partiregnskabsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "2 a" ⟨"active", 8, []⟩ .leaf)) "2 b" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5 a" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "6 a" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2 a, stk. 4", "2 a", 2⟩, ⟨"§ 2 a, stk. 4", "2 a", 3⟩, ⟨"§ 2 a, stk. 7", "2 a", 6⟩, ⟨"§ 2 b, stk. 1", "2 a", 6⟩, ⟨"§ 2 b, stk. 2", "2 a", 6⟩, ⟨"§ 2 b, stk. 3", "2 b", 1⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "2 a", 0⟩, ⟨"§ 3, stk. 3", "4", 1⟩, ⟨"§ 3, stk. 3", "2 a", 6⟩, ⟨"§ 5 a, stk. 1", "2 a", 1⟩, ⟨"§ 5 a, stk. 1", "2 b", 1⟩, ⟨"§ 5 a, stk. 1", "2 b", 2⟩, ⟨"§ 5 a, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "2", 4⟩, ⟨"§ 6 a, stk. 1", "2 a", 6⟩, ⟨"§ 6 a, stk. 1", "2 b", 1⟩, ⟨"§ 6 a, stk. 1", "2 b", 2⟩, ⟨"§ 6 a, stk. 1", "3", 0⟩, ⟨"§ 6 a, stk. 2", "4", 2⟩, ⟨"§ 6 a, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250110729
