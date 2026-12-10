import DkLaw.Basic

namespace DkLaw.D.A20210025629
open DkLaw

def law : Law :=
  ⟨"A20210025629", "/eli/lta/2021/256", "LBKH",
   "Bekendtgørelse af lov om lån til betaling af grundskyld m.v.", "Kommunal ejendomsbidragslåneloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 9, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 7, []⟩ .leaf))) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)) "9" ⟨"active", 5, []⟩ (.node (.node .leaf "9 a" ⟨"active", 6, []⟩ .leaf) "9 b" ⟨"active", 2, []⟩ (.node .leaf "9 c" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 1, stk. 8", "1", 1⟩, ⟨"§ 1, stk. 8", "1", 2⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 2⟩, ⟨"§ 4, stk. 1", "1", 8⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 0⟩, ⟨"§ 5, stk. 2", "1", 8⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 8, stk. 1", "1", 4⟩, ⟨"§ 9, stk. 1", "9 b", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9 b, stk. 2", "9 a", 2⟩, ⟨"§ 9 b, stk. 2", "9 a", 3⟩, ⟨"§ 9 b, stk. 2", "9 a", 4⟩, ⟨"§ 9 b, stk. 2", "9 a", 5⟩, ⟨"§ 9 c, stk. 2", "9 c", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210025629
