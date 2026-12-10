import DkLaw.Basic

namespace DkLaw.D.B20190152105
open DkLaw

def law : Law :=
  ⟨"B20190152105", "/eli/lta/2019/1521", "BEKH",
   "Bekendtgørelse om en inspektionsordning med henblik på sikker drift af ro-ro-passagerskibe og højhastighedspassagerfartøjer i rutefart", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 5, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "4", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "4", 1⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12", "10", 1⟩, ⟨"§ 18", "16", 1⟩, ⟨"§ 19, stk. 3", "17", 0⟩, ⟨"§ 19, stk. 3", "22", 2⟩, ⟨"§ 21, stk. 1", "16", 1⟩, ⟨"§ 21, stk. 1", "19", 2⟩, ⟨"§ 21, stk. 2", "16", 1⟩, ⟨"§ 21, stk. 2", "19", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "4", 1⟩, ⟨"§ 22, stk. 1", "10", 1⟩, ⟨"§ 23, stk. 5", "23", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190152105
