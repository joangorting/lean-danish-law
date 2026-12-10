import DkLaw.Basic

namespace DkLaw.D.B20180002405
open DkLaw

def law : Law :=
  ⟨"B20180002405", "/eli/lta/2018/24", "BEKH",
   "Bekendtgørelse om ikke erhvervsmæssig veterantogskørsel på det åbne jernbanenet", "Veteranbanebekendtgørelsen for jernbanenettet",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 8, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "9", 2⟩, ⟨"§ 2, stk. 2", "9", 3⟩, ⟨"§ 2, stk. 2", "7", 1⟩, ⟨"§ 2, stk. 2", "10", 2⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 3, stk. 3", "4", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "4", 2⟩, ⟨"§ 3, stk. 5", "4", 2⟩, ⟨"§ 7, stk. 3", "15", 1⟩, ⟨"§ 12, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 4", "15", 0⟩, ⟨"§ 23", "2", 4⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180002405
