import DkLaw.Basic

namespace DkLaw.D.B20210057105
open DkLaw

def law : Law :=
  ⟨"B20210057105", "/eli/lta/2021/571", "BEKH",
   "Bekendtgørelse om kompensation for faste omkostninger til virksomheder i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 9, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 10, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 1, stk. 1", "3", 3⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "5", 2⟩, ⟨"§ 2", "5", 3⟩, ⟨"§ 2", "5", 4⟩, ⟨"§ 2", "5", 5⟩, ⟨"§ 2", "8", 1⟩, ⟨"§ 2", "4", 3⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "5", 2⟩, ⟨"§ 3, stk. 2", "5", 3⟩, ⟨"§ 3, stk. 2", "5", 4⟩, ⟨"§ 3, stk. 2", "5", 5⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 6⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 3, stk. 6", "8", 3⟩, ⟨"§ 3, stk. 8", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 4", "11", 3⟩, ⟨"§ 5, stk. 5", "2", 0⟩, ⟨"§ 5, stk. 6", "9", 1⟩, ⟨"§ 5, stk. 6", "9", 2⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 4", "3", 3⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 7, stk. 5", "2", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "9", 1⟩, ⟨"§ 8, stk. 1", "9", 2⟩, ⟨"§ 8, stk. 2", "17", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "3", 6⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "6", 2⟩, ⟨"§ 8, stk. 4", "6", 3⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "6", 3⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "7", 4⟩, ⟨"§ 11, stk. 3", "3", 9⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 3", "3", 2⟩, ⟨"§ 12, stk. 3", "3", 3⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "2", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 5", "3", 6⟩, ⟨"§ 12, stk. 5", "8", 3⟩, ⟨"§ 12, stk. 6", "3", 5⟩, ⟨"§ 12, stk. 6", "3", 6⟩, ⟨"§ 12, stk. 7", "12", 1⟩, ⟨"§ 12, stk. 7", "12", 2⟩, ⟨"§ 12, stk. 8", "2", 0⟩, ⟨"§ 12, stk. 9", "12", 7⟩, ⟨"§ 12, stk. 9", "12", 8⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "5", 6⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "6", 2⟩, ⟨"§ 14, stk. 2", "6", 3⟩, ⟨"§ 15, stk. 4", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210057105
