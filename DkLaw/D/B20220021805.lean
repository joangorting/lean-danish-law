import DkLaw.Basic

namespace DkLaw.D.B20220021805
open DkLaw

def law : Law :=
  ⟨"B20220021805", "/eli/lta/2022/218", "BEKH",
   "Bekendtgørelse om midlertidig kompensationsordning for stedbundne faste omkostninger fra 1. december 2021 til 28. februar 2022 for institutioner på Kulturministeriet og Børne- og Undervisningsminister", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 8, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 8, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "5", 2⟩, ⟨"§ 1, stk. 2", "5", 3⟩, ⟨"§ 1, stk. 3", "5", 4⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "1", 3⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 4", "1", 3⟩, ⟨"§ 5, stk. 5", "1", 1⟩, ⟨"§ 5, stk. 5", "1", 2⟩, ⟨"§ 5, stk. 5", "1", 3⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 2", "9", 4⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "6", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "7", 3⟩, ⟨"§ 9, stk. 5", "7", 4⟩, ⟨"§ 10, stk. 2", "7", 3⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 10, stk. 6", "9", 1⟩, ⟨"§ 10, stk. 7", "10", 2⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 10, stk. 7", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 10, stk. 8", "10", 7⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 3", "6", 4⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "6", 2⟩, ⟨"§ 12, stk. 4", "6", 1⟩, ⟨"§ 12, stk. 4", "9", 4⟩, ⟨"§ 12, stk. 5", "6", 2⟩, ⟨"§ 12, stk. 5", "12", 4⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 8", "12", 2⟩, ⟨"§ 12, stk. 8", "12", 3⟩, ⟨"§ 12, stk. 8", "12", 4⟩, ⟨"§ 12, stk. 8", "12", 5⟩, ⟨"§ 12, stk. 8", "12", 6⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "7", 3⟩, ⟨"§ 14, stk. 3", "7", 4⟩, ⟨"§ 15, stk. 4", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220021805
