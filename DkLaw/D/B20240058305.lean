import DkLaw.Basic

namespace DkLaw.D.B20240058305
open DkLaw

def law : Law :=
  ⟨"B20240058305", "/eli/lta/2024/583", "BEKH",
   "Bekendtgørelse om foder og fodervirksomheder, og om straffebestemmelser for overtrædelse af relaterede EU-retsakter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 4, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 7, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 4, []⟩ .leaf)) "29" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 2⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 15, stk. 2", "19", 0⟩, ⟨"§ 16, stk. 3", "19", 0⟩, ⟨"§ 17", "19", 0⟩, ⟨"§ 17", "14", 1⟩, ⟨"§ 18", "19", 0⟩, ⟨"§ 18", "14", 1⟩, ⟨"§ 18", "15", 1⟩, ⟨"§ 18", "21", 0⟩, ⟨"§ 18", "23", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "21", 0⟩, ⟨"§ 19, stk. 1", "22", 0⟩, ⟨"§ 19, stk. 1", "26", 0⟩, ⟨"§ 19, stk. 1", "27", 0⟩, ⟨"§ 19, stk. 1", "29", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 26, stk. 2", "26", 6⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 6⟩, ⟨"§ 26, stk. 5", "26", 6⟩, ⟨"§ 26, stk. 6", "26", 2⟩, ⟨"§ 26, stk. 6", "26", 5⟩, ⟨"§ 26, stk. 7", "26", 2⟩, ⟨"§ 26, stk. 7", "26", 5⟩, ⟨"§ 26, stk. 7", "26", 6⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 30", "29", 0⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "9", 0⟩, ⟨"§ 31, stk. 1", "10", 1⟩, ⟨"§ 31, stk. 1", "10", 3⟩, ⟨"§ 31, stk. 1", "12", 0⟩, ⟨"§ 31, stk. 1", "14", 1⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "18", 0⟩, ⟨"§ 31, stk. 1", "20", 1⟩, ⟨"§ 31, stk. 1", "20", 2⟩, ⟨"§ 31, stk. 1", "20", 4⟩, ⟨"§ 31, stk. 1", "21", 0⟩, ⟨"§ 31, stk. 1", "23", 0⟩, ⟨"§ 31, stk. 1", "26", 1⟩, ⟨"§ 31, stk. 1", "26", 2⟩, ⟨"§ 31, stk. 1", "26", 3⟩, ⟨"§ 31, stk. 1", "26", 5⟩, ⟨"§ 31, stk. 1", "26", 6⟩, ⟨"§ 31, stk. 1", "26", 7⟩, ⟨"§ 31, stk. 1", "27", 0⟩, ⟨"§ 31, stk. 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240058305
