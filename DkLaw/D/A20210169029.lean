import DkLaw.Basic

namespace DkLaw.D.A20210169029
open DkLaw

def law : Law :=
  ⟨"A20210169029", "/eli/lta/2021/1690", "LBKH",
   "Bekendtgørelse af lov om Studievalg Danmark", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 2", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210169029
