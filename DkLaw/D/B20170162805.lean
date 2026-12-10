import DkLaw.Basic

namespace DkLaw.D.B20170162805
open DkLaw

def law : Law :=
  ⟨"B20170162805", "/eli/lta/2017/1628", "BEKH",
   "Bekendtgørelse om særlige krav til biler til erhvervsmæssig persontransport", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10", "1", 2⟩, ⟨"§ 10", "6", 2⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "27", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 1", "21", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "27", 0⟩, ⟨"§ 24, stk. 1", "2", 1⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 1", "5", 1⟩, ⟨"§ 24, stk. 1", "5", 2⟩, ⟨"§ 24, stk. 1", "5", 3⟩, ⟨"§ 24, stk. 1", "5", 4⟩, ⟨"§ 24, stk. 1", "5", 5⟩, ⟨"§ 24, stk. 1", "5", 6⟩, ⟨"§ 24, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 1", "8", 1⟩, ⟨"§ 24, stk. 1", "8", 2⟩, ⟨"§ 24, stk. 1", "10", 0⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "15", 1⟩, ⟨"§ 24, stk. 1", "16", 1⟩, ⟨"§ 24, stk. 1", "17", 0⟩, ⟨"§ 24, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "21", 2⟩, ⟨"§ 24, stk. 1", "22", 2⟩, ⟨"§ 24, stk. 1", "23", 1⟩, ⟨"§ 24, stk. 1", "23", 2⟩, ⟨"§ 24, stk. 1", "23", 3⟩, ⟨"§ 24, stk. 1", "28", 1⟩, ⟨"§ 24, stk. 1", "28", 3⟩, ⟨"§ 24, stk. 1", "29", 0⟩, ⟨"§ 27, stk. 1", "23", 2⟩, ⟨"§ 27, stk. 2", "11", 2⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 28, stk. 4", "14", 0⟩, ⟨"§ 28, stk. 4", "28", 1⟩, ⟨"§ 29", "28", 1⟩, ⟨"§ 29", "28", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170162805
