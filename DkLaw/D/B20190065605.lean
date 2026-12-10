import DkLaw.Basic

namespace DkLaw.D.B20190065605
open DkLaw

def law : Law :=
  ⟨"B20190065605", "/eli/lta/2019/656", "BEKH",
   "Bekendtgørelse om økologisk storkøkkendrift", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 7", "10", 3⟩, ⟨"§ 11, stk. 1", "10", 3⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 11, stk. 2", "10", 4⟩, ⟨"§ 11, stk. 2", "10", 5⟩, ⟨"§ 11, stk. 2", "10", 6⟩, ⟨"§ 11, stk. 2", "10", 7⟩, ⟨"§ 11, stk. 2", "12", 2⟩, ⟨"§ 11, stk. 2", "12", 3⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 2⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "11", 2⟩, ⟨"§ 14", "10", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 16, stk. 3", "17", 3⟩, ⟨"§ 16, stk. 3", "18", 1⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 4", "16", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21, stk. 1", "10", 2⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 2", "22", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 2", "3", 2⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23", "10", 4⟩, ⟨"§ 23", "15", 0⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "7", 1⟩, ⟨"§ 24, stk. 1", "7", 2⟩, ⟨"§ 24, stk. 1", "7", 3⟩, ⟨"§ 24, stk. 1", "8", 0⟩, ⟨"§ 24, stk. 1", "9", 0⟩, ⟨"§ 24, stk. 1", "10", 2⟩, ⟨"§ 24, stk. 1", "10", 5⟩, ⟨"§ 24, stk. 1", "10", 7⟩, ⟨"§ 24, stk. 1", "11", 0⟩, ⟨"§ 24, stk. 1", "12", 1⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "16", 2⟩, ⟨"§ 24, stk. 1", "16", 3⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 24, stk. 1", "18", 1⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 24, stk. 1", "20", 1⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "10", 8⟩, ⟨"§ 24, stk. 1", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 22, stk. 2", "§ 3, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190065605
