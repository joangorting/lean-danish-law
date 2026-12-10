import DkLaw.Basic

namespace DkLaw.D.B20230157705
open DkLaw

def law : Law :=
  ⟨"B20230157705", "/eli/lta/2023/1577", "BEKH",
   "Bekendtgørelse for Færøerne om opgørelse af den virksomhedsspecifikke kontracykliske buffersats, de maksimale udlodningsbeløb og indholdet af en kapitalbevaringsplan for visse finansielle virksomheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 5⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 5⟩, ⟨"§ 11, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "3", 2⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230157705
