import DkLaw.Basic

namespace DkLaw.D.B20240160705
open DkLaw

def law : Law :=
  ⟨"B20240160705", "/eli/lta/2024/1607", "BEKH",
   "Bekendtgørelse om kompetencekrav og krav til godt omdømme for ansatte i forsikringsselskaber, genforsikringsselskaber og ansatte hos en forsikringsformidler og en genforsikringsformidler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 2", "4", 3⟩, ⟨"§ 5, stk. 2", "4", 4⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "13", 0⟩, ⟨"§ 5, stk. 5", "7", 0⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "13", 0⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 2", "6", 4⟩, ⟨"§ 6, stk. 3", "9", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "13", 6⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 2⟩, ⟨"§ 7, stk. 2", "5", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 1", "4", 4⟩, ⟨"§ 9", "6", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 7", "5", 4⟩, ⟨"§ 13, stk. 2", "3", 0⟩, ⟨"§ 13, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 5", "4", 2⟩, ⟨"§ 13, stk. 5", "4", 3⟩, ⟨"§ 13, stk. 6", "4", 2⟩, ⟨"§ 13, stk. 6", "6", 2⟩, ⟨"§ 13, stk. 7", "4", 0⟩, ⟨"§ 13, stk. 8", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240160705
