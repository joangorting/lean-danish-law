import DkLaw.Basic

namespace DkLaw.D.B20220008905
open DkLaw

def law : Law :=
  ⟨"B20220008905", "/eli/lta/2022/89", "BEKH",
   "Bekendtgørelse om en midlertidig kompensationsordning i perioden den 1. december 2021 til 28. februar 2022 for freelancere mv. i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 12, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "4", 6⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 7", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 4", "2", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "2", 4⟩, ⟨"§ 9, stk. 3", "4", 3⟩, ⟨"§ 9, stk. 3", "4", 4⟩, ⟨"§ 9, stk. 4", "1", 3⟩, ⟨"§ 9, stk. 5", "2", 0⟩, ⟨"§ 9, stk. 8", "20", 0⟩, ⟨"§ 9, stk. 8", "9", 2⟩, ⟨"§ 9, stk. 8", "9", 3⟩, ⟨"§ 9, stk. 8", "9", 4⟩, ⟨"§ 9, stk. 8", "9", 5⟩, ⟨"§ 9, stk. 8", "9", 6⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 9, stk. 8", "9", 8⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 11, stk. 1", "10", 6⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "18", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 16, stk. 7", "16", 1⟩, ⟨"§ 16, stk. 8", "4", 6⟩, ⟨"§ 16, stk. 8", "16", 1⟩, ⟨"§ 16, stk. 9", "16", 1⟩, ⟨"§ 16, stk. 9", "16", 2⟩, ⟨"§ 16, stk. 9", "16", 3⟩, ⟨"§ 16, stk. 9", "16", 4⟩, ⟨"§ 16, stk. 9", "16", 5⟩, ⟨"§ 16, stk. 9", "16", 6⟩, ⟨"§ 16, stk. 9", "16", 7⟩, ⟨"§ 16, stk. 11", "15", 2⟩, ⟨"§ 16, stk. 11", "16", 11⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "5", 4⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 2", "§ 2, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220008905
