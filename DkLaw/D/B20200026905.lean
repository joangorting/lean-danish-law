import DkLaw.Basic

namespace DkLaw.D.B20200026905
open DkLaw

def law : Law :=
  ⟨"B20200026905", "/eli/lta/2020/269", "BEKH",
   "Bekendtgørelse om henlæggelse af opgaver og beføjelser til Naturstyrelsen, herunder Kystdirektoratet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 15", "1", 0⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 20, stk. 1", "23", 0⟩, ⟨"§ 20, stk. 1", "25", 0⟩, ⟨"§ 20, stk. 1", "26", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 23", "6", 0⟩, ⟨"§ 23", "2", 0⟩, ⟨"§ 23", "8", 0⟩, ⟨"§ 23", "10", 0⟩, ⟨"§ 23", "12", 0⟩, ⟨"§ 23", "15", 0⟩, ⟨"§ 23", "9", 0⟩, ⟨"§ 28", "12", 0⟩, ⟨"§ 28", "18", 0⟩, ⟨"§ 30", "21", 0⟩, ⟨"§ 30", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200026905
