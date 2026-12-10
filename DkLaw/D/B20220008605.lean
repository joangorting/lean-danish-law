import DkLaw.Basic

namespace DkLaw.D.B20220008605
open DkLaw

def law : Law :=
  ⟨"B20220008605", "/eli/lta/2022/86", "BEKH",
   "Bekendtgørelse om midlertidig kompensationsordning for stedbundne faste omkostninger fra 1. december 2021 til 28. februar 2022 for virksomheder i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 14, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 1, stk. 2", "3", 3⟩, ⟨"§ 1, stk. 3", "3", 4⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 3⟩, ⟨"§ 3, stk. 5", "1", 1⟩, ⟨"§ 3, stk. 5", "1", 2⟩, ⟨"§ 3, stk. 5", "1", 3⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 2", "7", 4⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "1", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "15", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "4", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "5", 3⟩, ⟨"§ 7, stk. 5", "5", 4⟩, ⟨"§ 8, stk. 2", "5", 3⟩, ⟨"§ 8, stk. 2", "5", 4⟩, ⟨"§ 8, stk. 6", "7", 1⟩, ⟨"§ 8, stk. 7", "8", 2⟩, ⟨"§ 8, stk. 7", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 8, stk. 8", "8", 7⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 3", "4", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "2", 0⟩, ⟨"§ 10, stk. 7", "10", 1⟩, ⟨"§ 10, stk. 8", "10", 0⟩, ⟨"§ 10, stk. 8", "7", 1⟩, ⟨"§ 10, stk. 8", "10", 1⟩, ⟨"§ 10, stk. 9", "4", 2⟩, ⟨"§ 10, stk. 9", "7", 3⟩, ⟨"§ 10, stk. 10", "4", 2⟩, ⟨"§ 10, stk. 10", "10", 9⟩, ⟨"§ 10, stk. 11", "10", 1⟩, ⟨"§ 10, stk. 11", "10", 2⟩, ⟨"§ 10, stk. 11", "10", 3⟩, ⟨"§ 10, stk. 11", "10", 4⟩, ⟨"§ 10, stk. 11", "10", 5⟩, ⟨"§ 10, stk. 11", "10", 6⟩, ⟨"§ 10, stk. 13", "12", 2⟩, ⟨"§ 10, stk. 13", "10", 12⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "5", 3⟩, ⟨"§ 12, stk. 3", "5", 4⟩, ⟨"§ 13, stk. 4", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220008605
