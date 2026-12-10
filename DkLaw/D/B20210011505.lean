import DkLaw.Basic

namespace DkLaw.D.B20210011505
open DkLaw

def law : Law :=
  ⟨"B20210011505", "/eli/lta/2021/115", "BEKH",
   "Bekendtgørelse om kompensation for stedbundne faste omkostninger til restriktionsramte virksomheder som følge af COVID-19", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 9, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 2", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 4⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "7", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 5", "1", 2⟩, ⟨"§ 3, stk. 6", "1", 2⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 8", "1", 2⟩, ⟨"§ 3, stk. 8", "1", 3⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 3⟩, ⟨"§ 3, stk. 8", "3", 4⟩, ⟨"§ 3, stk. 8", "3", 5⟩, ⟨"§ 3, stk. 8", "3", 6⟩, ⟨"§ 4, stk. 1", "7", 3⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "4", 5⟩, ⟨"§ 7, stk. 2", "14", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "5", 3⟩, ⟨"§ 7, stk. 4", "5", 4⟩, ⟨"§ 8, stk. 2", "5", 3⟩, ⟨"§ 8, stk. 2", "5", 4⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 3", "4", 3⟩, ⟨"§ 9, stk. 5", "4", 5⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "4", 1⟩, ⟨"§ 10, stk. 3", "7", 3⟩, ⟨"§ 10, stk. 4", "4", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 2", "5", 3⟩, ⟨"§ 12, stk. 2", "5", 4⟩, ⟨"§ 15, stk. 3", "2", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210011505
