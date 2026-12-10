import DkLaw.Basic

namespace DkLaw.D.B20240003005
open DkLaw

def law : Law :=
  ⟨"B20240003005", "/eli/lta/2024/30", "BEKH",
   "Bekendtgørelse om bedømmelse af stemmesedler afgivet til kommunale og regionale valg", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 4, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "11", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14, stk. 2", "11", 0⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 2", "22", 2⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 25", "22", 2⟩, ⟨"§ 26, stk. 1", "20", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 31, stk. 1", "29", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 2", "13", 0⟩, ⟨"§ 32, stk. 2", "27", 0⟩, ⟨"§ 32, stk. 2", "28", 0⟩, ⟨"§ 32, stk. 2", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240003005
