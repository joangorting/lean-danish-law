import DkLaw.Basic

namespace DkLaw.D.B20220007605
open DkLaw

def law : Law :=
  ⟨"B20220007605", "/eli/lta/2022/76", "BEKH",
   "Bekendtgørelse om en målrettet lønkompensationsordning fra december 2021 til januar 2022 til virksomheder i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "10", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 6", "13", 0⟩, ⟨"§ 4, stk. 1", "3", 6⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "3", 6⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "3", 6⟩, ⟨"§ 5, stk. 6", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 2", "7", 1⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 3⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "4", 4⟩, ⟨"§ 7, stk. 1", "4", 5⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "3", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "18", 0⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 4", "5", 4⟩, ⟨"§ 7, stk. 4", "5", 5⟩, ⟨"§ 8, stk. 2", "5", 4⟩, ⟨"§ 8, stk. 2", "5", 5⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10", "1", 2⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 10", "3", 6⟩, ⟨"§ 10", "4", 4⟩, ⟨"§ 10", "4", 5⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "5", 1⟩, ⟨"§ 10", "5", 2⟩, ⟨"§ 10", "5", 6⟩, ⟨"§ 10", "2", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "12", 0⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "12", 2⟩, ⟨"§ 11, stk. 6", "5", 4⟩, ⟨"§ 11, stk. 6", "5", 5⟩, ⟨"§ 13, stk. 1", "3", 6⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 3", "10", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 7", "12", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 17", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220007605
