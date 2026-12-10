import DkLaw.Basic

namespace DkLaw.D.A20230018229
open DkLaw

def law : Law :=
  ⟨"A20230018229", "/eli/lta/2023/182", "LBKH",
   "Bekendtgørelse af lov om tv-overvågning", "TV-overvågningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "2 a" ⟨"active", 1, []⟩ (.node (.node .leaf "2 b" ⟨"active", 1, []⟩ .leaf) "2 c" ⟨"active", 3, []⟩ .leaf)) "2 d" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "2 e" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "3 a" ⟨"active", 2, []⟩ (.node .leaf "3 b" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf) "4 b" ⟨"active", 1, []⟩ .leaf) "4 c" ⟨"active", 5, []⟩ (.node .leaf "4 d" ⟨"active", 3, []⟩ .leaf)) "4 e" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "6 a" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2 a", "2", 2⟩, ⟨"§ 2 b", "2", 2⟩, ⟨"§ 2 c, stk. 3", "2 c", 1⟩, ⟨"§ 2 d, stk. 2", "2 d", 1⟩, ⟨"§ 2 d, stk. 3", "2 d", 2⟩, ⟨"§ 2 e, stk. 2", "2 e", 1⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "3 a", 1⟩, ⟨"§ 4 c, stk. 3", "4 c", 2⟩, ⟨"§ 4 c, stk. 4", "4 c", 1⟩, ⟨"§ 4 c, stk. 5", "4 c", 4⟩, ⟨"§ 4 c, stk. 5", "4 c", 2⟩, ⟨"§ 4 d, stk. 1", "2 a", 0⟩, ⟨"§ 4 d, stk. 1", "2 c", 0⟩, ⟨"§ 4 d, stk. 2", "4 c", 1⟩, ⟨"§ 4 d, stk. 2", "4 d", 1⟩, ⟨"§ 4 d, stk. 3", "4 d", 1⟩, ⟨"§ 4 e", "4 c", 0⟩, ⟨"§ 4 e", "4 d", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "3 a", 1⟩, ⟨"§ 5, stk. 1", "2 e", 0⟩, ⟨"§ 5, stk. 2", "4 c", 0⟩, ⟨"§ 5, stk. 3", "4 b", 0⟩, ⟨"§ 5, stk. 4", "4", 0⟩, ⟨"§ 6 a", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230018229
