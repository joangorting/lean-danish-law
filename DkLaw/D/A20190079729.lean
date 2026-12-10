import DkLaw.Basic

namespace DkLaw.D.A20190079729
open DkLaw

def law : Law :=
  ⟨"A20190079729", "/eli/lta/2019/797", "LBKH",
   "Bekendtgørelse af lov om bygnings- og boligregistrering", "BBR-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "1 a" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node (.node .leaf "11" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "3 a" ⟨"repealed", 0, []⟩ .leaf) "3 b" ⟨"repealed", 0, []⟩ .leaf) "3 c" ⟨"repealed", 0, []⟩ (.node .leaf "3 d" ⟨"repealed", 0, []⟩ .leaf))) "3 e" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "3 f" ⟨"repealed", 0, []⟩ .leaf) "3 g" ⟨"repealed", 0, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ (.node .leaf "9 a" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a, stk. 1", "1 a", 2⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 5", "5", 0⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 4⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190079729
