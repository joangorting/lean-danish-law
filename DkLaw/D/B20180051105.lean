import DkLaw.Basic

namespace DkLaw.D.B20180051105
open DkLaw

def law : Law :=
  ⟨"B20180051105", "/eli/lta/2018/511", "BEKH",
   "Bekendtgørelse om adgang til udøvelse af virksomhed som farmaceut eller farmakonom på apoteker i Danmark for statsborgere fra EU- og EØS-lande m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 13", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180051105
