import DkLaw.Basic

namespace DkLaw.D.B20170147105
open DkLaw

def law : Law :=
  ⟨"B20170147105", "/eli/lta/2017/1471", "BEKH",
   "Bekendtgørelse om forbrænding af visse typer af træaffald på trævareforarbejdende virksomheder", "Træaffaldsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 4, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 2", "12", 0⟩, ⟨"§ 6, stk. 2", "14", 0⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 3", "11", 0⟩, ⟨"§ 6, stk. 3", "12", 0⟩, ⟨"§ 6, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 4", "19", 0⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 4", "19", 3⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 1", "20", 4⟩, ⟨"§ 25, stk. 1", "5", 0⟩, ⟨"§ 25, stk. 1", "7", 0⟩, ⟨"§ 25, stk. 1", "9", 0⟩, ⟨"§ 25, stk. 1", "10", 0⟩, ⟨"§ 25, stk. 1", "8", 0⟩, ⟨"§ 25, stk. 1", "11", 0⟩, ⟨"§ 25, stk. 1", "12", 0⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "15", 0⟩, ⟨"§ 25, stk. 1", "18", 0⟩, ⟨"§ 25, stk. 1", "19", 0⟩, ⟨"§ 25, stk. 1", "20", 0⟩, ⟨"§ 25, stk. 1", "21", 0⟩, ⟨"§ 25, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 1", "10", 0⟩, ⟨"§ 27, stk. 1", "14", 0⟩, ⟨"§ 27, stk. 1", "17", 0⟩, ⟨"§ 27, stk. 1", "18", 4⟩, ⟨"§ 27, stk. 1", "19", 0⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "22", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 2", "11", 0⟩, ⟨"§ 27, stk. 2", "18", 1⟩, ⟨"§ 27, stk. 2", "18", 2⟩, ⟨"§ 27, stk. 2", "18", 3⟩, ⟨"§ 27, stk. 2", "21", 0⟩, ⟨"§ 27, stk. 3", "9", 0⟩, ⟨"§ 27, stk. 3", "13", 0⟩, ⟨"§ 27, stk. 3", "16", 0⟩, ⟨"§ 27, stk. 4", "11", 0⟩, ⟨"§ 28", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170147105
