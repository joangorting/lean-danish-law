import DkLaw.Basic

namespace DkLaw.D.B20180002505
open DkLaw

def law : Law :=
  ⟨"B20180002505", "/eli/lta/2018/25", "BEKH",
   "Bekendtgørelse om ikke erhvervsmæssig jernbanedrift af veteranbane og kørsel med veterantog på veteranbane m.m.", "Veteranbanebekendtgørelsen for egne baner m.m.",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "7", 1⟩, ⟨"§ 2, stk. 2", "9", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 3", "4", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "4", 2⟩, ⟨"§ 3, stk. 5", "4", 2⟩, ⟨"§ 7, stk. 3", "18", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "11", 1⟩, ⟨"§ 10, stk. 2", "12", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 5", "12", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 3", "12", 2⟩, ⟨"§ 14", "13", 2⟩, ⟨"§ 17, stk. 4", "18", 1⟩, ⟨"§ 26", "2", 3⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180002505
