import DkLaw.Basic

namespace DkLaw.D.B20240140105
open DkLaw

def law : Law :=
  ⟨"B20240140105", "/eli/lta/2024/1401", "BEKH",
   "Bekendtgørelse om opgørelse af den økonomiske værdi af en forsikringstagers produkt ved omvalg", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 4", "4", 0⟩, ⟨"§ 12, stk. 4", "11", 0⟩, ⟨"§ 13, stk. 3", "5", 0⟩, ⟨"§ 13, stk. 4", "7", 0⟩, ⟨"§ 13, stk. 5", "11", 0⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "5", 2⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 1⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 2⟩, ⟨"§ 16, stk. 1", "12", 3⟩, ⟨"§ 16, stk. 1", "12", 4⟩, ⟨"§ 16, stk. 1", "13", 1⟩, ⟨"§ 16, stk. 1", "13", 3⟩, ⟨"§ 16, stk. 1", "13", 4⟩, ⟨"§ 16, stk. 1", "13", 5⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240140105
