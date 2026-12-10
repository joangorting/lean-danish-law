import DkLaw.Basic

namespace DkLaw.D.B20210011605
open DkLaw

def law : Law :=
  ⟨"B20210011605", "/eli/lta/2021/116", "BEKH",
   "Bekendtgørelse om kulturbankeproduktion af muslinger og østers", "Kulturbankebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 3", "8", 2⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 1", "10", 11⟩, ⟨"§ 13, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 1", "§ 10, stk. 11", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210011605
