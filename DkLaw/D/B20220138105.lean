import DkLaw.Basic

namespace DkLaw.D.B20220138105
open DkLaw

def law : Law :=
  ⟨"B20220138105", "/eli/lta/2022/1381", "BEKH",
   "Bekendtgørelse om budget og regnskabsvæsen m.v. for fællesfonden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 1⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 4⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220138105
