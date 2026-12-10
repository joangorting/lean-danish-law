import DkLaw.Basic

namespace DkLaw.D.B20130148205
open DkLaw

def law : Law :=
  ⟨"B20130148205", "/eli/lta/2013/1482", "BEKH",
   "Bekendtgørelse om fiskeri og fredningsbælter i Ringkøbing Fjord, Stadil Fjord og Von Å", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 5⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 16, stk. 2", "2", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "13", 2⟩, ⟨"§ 17, stk. 2", "2", 0⟩, ⟨"§ 17, stk. 3", "9", 0⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "3", 1⟩, ⟨"§ 20, stk. 1", "3", 2⟩, ⟨"§ 20, stk. 1", "3", 3⟩, ⟨"§ 20, stk. 1", "3", 4⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130148205
