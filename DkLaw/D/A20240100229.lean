import DkLaw.Basic

namespace DkLaw.D.A20240100229
open DkLaw

def law : Law :=
  ⟨"A20240100229", "/eli/lta/2024/1002", "LBKH",
   "Bekendtgørelse af lov om barselsudligning på det private arbejdsmarked (barselsudligningsloven)", "Barselsudligningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "3 a" ⟨"active", 1, []⟩ .leaf))) "3 b" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "3 c" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf) "4 a" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "7 a" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 6⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 3 b, stk. 1", "3 a", 0⟩, ⟨"§ 3 b, stk. 1", "3", 2⟩, ⟨"§ 3 b, stk. 3", "3", 3⟩, ⟨"§ 3 c", "2", 0⟩, ⟨"§ 3 c", "3 a", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7 a, stk. 1", "2", 0⟩, ⟨"§ 7 a, stk. 1", "3 c", 0⟩, ⟨"§ 7 a, stk. 1", "4", 0⟩, ⟨"§ 7 a, stk. 1", "4 a", 0⟩, ⟨"§ 7 a, stk. 4", "4", 1⟩, ⟨"§ 7 a, stk. 4", "7 a", 1⟩, ⟨"§ 8", "3", 2⟩, ⟨"§ 8", "3", 3⟩, ⟨"§ 8", "4", 4⟩, ⟨"§ 10, stk. 2", "3 c", 0⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 3", "4 a", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "3 a", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "4 a", 0⟩, ⟨"§ 12, stk. 1", "5", 2⟩, ⟨"§ 12, stk. 1", "5", 3⟩, ⟨"§ 14", "5", 2⟩, ⟨"§ 14", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240100229
