import DkLaw.Basic

namespace DkLaw.D.B20230118405
open DkLaw

def law : Law :=
  ⟨"B20230118405", "/eli/lta/2023/1184", "BEKH",
   "Bekendtgørelse om administration af tilskud fra puljer under Styrelsen for Arbejdsmarked og Rekruttering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 6, []⟩ (.node .leaf "15" ⟨"active", 6, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 6, []⟩ .leaf)) "2" ⟨"active", 7, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 7", "28", 0⟩, ⟨"§ 5, stk. 1", "28", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 3", "28", 0⟩, ⟨"§ 7, stk. 5", "28", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 2", "28", 0⟩, ⟨"§ 11, stk. 2", "28", 0⟩, ⟨"§ 11, stk. 6", "2", 1⟩, ⟨"§ 11, stk. 6", "28", 0⟩, ⟨"§ 11, stk. 7", "2", 1⟩, ⟨"§ 15, stk. 6", "7", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 5", "2", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 6", "28", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25", "28", 0⟩, ⟨"§ 26, stk. 2", "28", 0⟩, ⟨"§ 28", "2", 7⟩, ⟨"§ 28", "5", 1⟩, ⟨"§ 28", "7", 3⟩, ⟨"§ 28", "7", 5⟩, ⟨"§ 28", "9", 0⟩, ⟨"§ 28", "11", 2⟩, ⟨"§ 28", "11", 6⟩, ⟨"§ 28", "19", 6⟩, ⟨"§ 28", "25", 1⟩, ⟨"§ 28", "26", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230118405
