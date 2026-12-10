import DkLaw.Basic

namespace DkLaw.D.B20210224505
open DkLaw

def law : Law :=
  ⟨"B20210224505", "/eli/lta/2021/2245", "BEKH",
   "Bekendtgørelse om uddannelseskrav for den besætningsansvarlige for landbrugsmæssigt hold af grise, malkekvæg og æglæggende høner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 1", "24", 3⟩, ⟨"§ 1, stk. 1", "24", 4⟩, ⟨"§ 1, stk. 1", "24", 5⟩, ⟨"§ 1, stk. 1", "24", 6⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "15", 2⟩, ⟨"§ 18, stk. 3", "15", 0⟩, ⟨"§ 18, stk. 3", "4", 0⟩, ⟨"§ 19, stk. 1", "1", 2⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 4", "19", 5⟩, ⟨"§ 19, stk. 5", "4", 0⟩, ⟨"§ 22, stk. 3", "5", 2⟩, ⟨"§ 22, stk. 4", "4", 0⟩, ⟨"§ 22, stk. 4", "24", 4⟩, ⟨"§ 22, stk. 4", "24", 5⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 1", "18", 3⟩, ⟨"§ 23, stk. 1", "19", 2⟩, ⟨"§ 23, stk. 1", "19", 5⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 1", "22", 2⟩, ⟨"§ 23, stk. 1", "22", 3⟩, ⟨"§ 23, stk. 1", "22", 4⟩, ⟨"§ 24, stk. 4", "4", 0⟩, ⟨"§ 24, stk. 5", "4", 0⟩, ⟨"§ 24, stk. 6", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210224505
