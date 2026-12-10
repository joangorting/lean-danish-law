import DkLaw.Basic

namespace DkLaw.D.B20250128105
open DkLaw

def law : Law :=
  ⟨"B20250128105", "/eli/lta/2025/1281", "BEKH",
   "Bekendtgørelse om ordninger under afvikling i Danmarks Eksport- og Investeringsfond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 8", "2", 2⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 5, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 8, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250128105
