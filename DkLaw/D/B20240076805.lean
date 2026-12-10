import DkLaw.Basic

namespace DkLaw.D.B20240076805
open DkLaw

def law : Law :=
  ⟨"B20240076805", "/eli/lta/2024/768", "BEKH",
   "Bekendtgørelse om vandkvalitet på visse søgående passagerskibe, der afsalter havvand, befordrer passagerer og fungerer som vandforsyning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 8, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240076805
