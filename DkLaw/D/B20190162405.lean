import DkLaw.Basic

namespace DkLaw.D.B20190162405
open DkLaw

def law : Law :=
  ⟨"B20190162405", "/eli/lta/2019/1624", "BEKH",
   "Bekendtgørelse om pristillæg til elektricitet fremstillet på visse solcelleanlæg og andre vedvarende energianlæg end vindmøller eller anlæg, der producerer elektricitet ved anvendelse af biogas, forga", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 10, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "47", 3⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 5", "2", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "6", 4⟩, ⟨"§ 5, stk. 3", "6", 4⟩, ⟨"§ 5, stk. 4", "47", 9⟩, ⟨"§ 5, stk. 4", "6", 4⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 10", "5", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 4⟩, ⟨"§ 7, stk. 2", "7", 5⟩, ⟨"§ 7, stk. 3", "6", 8⟩, ⟨"§ 7, stk. 3", "7", 4⟩, ⟨"§ 7, stk. 3", "7", 5⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 5", "7", 0⟩, ⟨"§ 8, stk. 7", "6", 0⟩, ⟨"§ 9, stk. 1", "47", 2⟩, ⟨"§ 9, stk. 1", "47", 3⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "10", 4⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "9", 4⟩, ⟨"§ 11, stk. 3", "11", 6⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 13, stk. 1", "5", 4⟩, ⟨"§ 13, stk. 1", "5", 5⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 5⟩, ⟨"§ 13, stk. 1", "47", 2⟩, ⟨"§ 13, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14", "13", 3⟩, ⟨"§ 15", "13", 2⟩, ⟨"§ 15", "13", 3⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 5, stk. 4", "§ 47", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 13, stk. 1", "§ 47", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190162405
