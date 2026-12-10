import DkLaw.Basic

namespace DkLaw.D.A20220150729
open DkLaw

def law : Law :=
  ⟨"A20220150729", "/eli/lta/2022/1507", "LBKH",
   "Bekendtgørelse af lov om specialpædagogisk støtte ved videregående uddannelser m.v.", "SPS-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "11 a" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 7, []⟩ (.node .leaf "12 a" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17 a" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "3 a" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 3", "11 a", 0⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3 a, stk. 1", "12", 3⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 3 a, stk. 3", "3 a", 1⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 11 a, stk. 2", "11 a", 1⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 6", "12", 2⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17 a, stk. 2", "17 a", 1⟩, ⟨"§ 17 a, stk. 3", "17 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220150729
