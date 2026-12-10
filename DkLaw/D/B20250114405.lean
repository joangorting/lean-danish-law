import DkLaw.Basic

namespace DkLaw.D.B20250114405
open DkLaw

def law : Law :=
  ⟨"B20250114405", "/eli/lta/2025/1144", "BEKH",
   "Bekendtgørelse om registrering og kontrol af oplysninger om fisk, der landes direkte, og fisk, der importeres", "Kontrolbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "8", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "8", 2⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "23", 0⟩, ⟨"§ 10, stk. 1", "11", 1⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 2", "15", 3⟩, ⟨"§ 11, stk. 1", "15", 3⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "15", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 2", "18", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 20, stk. 2", "21", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "3", 0⟩, ⟨"§ 23, stk. 2", "7", 0⟩, ⟨"§ 23, stk. 2", "8", 0⟩, ⟨"§ 23, stk. 2", "10", 0⟩, ⟨"§ 25, stk. 1", "3", 0⟩, ⟨"§ 25, stk. 1", "5", 0⟩, ⟨"§ 25, stk. 1", "6", 1⟩, ⟨"§ 25, stk. 1", "6", 2⟩, ⟨"§ 25, stk. 1", "7", 0⟩, ⟨"§ 25, stk. 1", "8", 1⟩, ⟨"§ 25, stk. 1", "10", 0⟩, ⟨"§ 25, stk. 1", "11", 1⟩, ⟨"§ 25, stk. 1", "12", 1⟩, ⟨"§ 25, stk. 1", "13", 0⟩, ⟨"§ 25, stk. 1", "15", 0⟩, ⟨"§ 25, stk. 1", "16", 1⟩, ⟨"§ 25, stk. 1", "16", 2⟩, ⟨"§ 25, stk. 1", "16", 3⟩, ⟨"§ 25, stk. 1", "17", 0⟩, ⟨"§ 25, stk. 1", "18", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250114405
