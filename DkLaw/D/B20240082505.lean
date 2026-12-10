import DkLaw.Basic

namespace DkLaw.D.B20240082505
open DkLaw

def law : Law :=
  ⟨"B20240082505", "/eli/lta/2024/825", "BEKH",
   "Bekendtgørelse om politiets anvendelse af visse magtmidler m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 5, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 3", "15", 0⟩, ⟨"§ 3", "20", 0⟩, ⟨"§ 3", "26", 0⟩, ⟨"§ 3", "31", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 24", "20", 0⟩, ⟨"§ 35", "4", 0⟩, ⟨"§ 35", "10", 0⟩, ⟨"§ 35", "15", 0⟩, ⟨"§ 35", "20", 0⟩, ⟨"§ 35", "26", 0⟩, ⟨"§ 35", "31", 0⟩, ⟨"§ 37, stk. 3", "10", 0⟩, ⟨"§ 37, stk. 3", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240082505
