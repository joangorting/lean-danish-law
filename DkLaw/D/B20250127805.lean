import DkLaw.Basic

namespace DkLaw.D.B20250127805
open DkLaw

def law : Law :=
  ⟨"B20250127805", "/eli/lta/2025/1278", "BEKH",
   "Bekendtgørelse om fravigelse af visse regler vedrørende produktion af enheder indeholdende fast drivmiddel og tilknyttede aktiviteter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17", "1", 0⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 19", "1", 0⟩, ⟨"§ 20", "1", 0⟩, ⟨"§ 21", "1", 0⟩, ⟨"§ 26, stk. 2", "22", 0⟩, ⟨"§ 27", "1", 0⟩, ⟨"§ 28", "1", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250127805
