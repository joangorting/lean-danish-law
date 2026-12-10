import DkLaw.Basic

namespace DkLaw.D.B20260090305
open DkLaw

def law : Law :=
  ⟨"B20260090305", "/eli/lta/2026/903", "BEKH",
   "Bekendtgørelse for Danmark og Færøerne om eftersøgning og redning på luftfartsområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf)) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "8", 0⟩, ⟨"§ 4", "21", 0⟩, ⟨"§ 5", "22", 0⟩, ⟨"§ 5", "23", 0⟩, ⟨"§ 6", "24", 0⟩, ⟨"§ 6", "35", 0⟩, ⟨"§ 7", "14", 0⟩, ⟨"§ 7", "16", 0⟩, ⟨"§ 7", "17", 0⟩, ⟨"§ 7", "18", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 29", "30", 0⟩, ⟨"§ 29", "31", 0⟩, ⟨"§ 34", "33", 0⟩, ⟨"§ 36", "8", 0⟩, ⟨"§ 38, stk. 1", "8", 0⟩, ⟨"§ 38, stk. 1", "14", 0⟩, ⟨"§ 38, stk. 1", "16", 0⟩, ⟨"§ 38, stk. 1", "23", 0⟩, ⟨"§ 38, stk. 2", "24", 0⟩, ⟨"§ 38, stk. 2", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260090305
