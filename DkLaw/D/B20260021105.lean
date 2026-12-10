import DkLaw.Basic

namespace DkLaw.D.B20260021105
open DkLaw

def law : Law :=
  ⟨"B20260021105", "/eli/lta/2026/211", "BEKH",
   "Bekendtgørelse om sikkerhedsarbejde i fiskeskibe (Arbejdsmiljø i skibe)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 6, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 7, []⟩ (.node .leaf "25" ⟨"active", 6, []⟩ .leaf)) "26" ⟨"active", 5, []⟩ (.node (.node .leaf "27" ⟨"active", 5, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "5", 3⟩, ⟨"§ 8, stk. 3", "8", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 4", "18", 0⟩, ⟨"§ 17, stk. 6", "18", 0⟩, ⟨"§ 18, stk. 4", "11", 0⟩, ⟨"§ 18, stk. 4", "14", 0⟩, ⟨"§ 19, stk. 2", "1", 2⟩, ⟨"§ 27, stk. 2", "26", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260021105
