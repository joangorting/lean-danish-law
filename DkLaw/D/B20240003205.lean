import DkLaw.Basic

namespace DkLaw.D.B20240003205
open DkLaw

def law : Law :=
  ⟨"B20240003205", "/eli/lta/2024/32", "BEKH",
   "Bekendtgørelse om bedømmelse af stemmesedler afgivet til bindende kommunale folkeafstemninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 2", "17", 0⟩, ⟨"§ 23, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 2", "20", 0⟩, ⟨"§ 23, stk. 2", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240003205
