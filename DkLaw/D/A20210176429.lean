import DkLaw.Basic

namespace DkLaw.D.A20210176429
open DkLaw

def law : Law :=
  ⟨"A20210176429", "/eli/lta/2021/1764", "LBKH",
   "Bekendtgørelse af lov om videreanvendelse af den offentlige sektors informationer", "PSI-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "11 a" ⟨"active", 2, []⟩ .leaf)) "11 b" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "2 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "11 a", 0⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 6", "11 b", 0⟩, ⟨"§ 8, stk. 6", "2", 3⟩, ⟨"§ 8, stk. 6", "11 a", 2⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210176429
