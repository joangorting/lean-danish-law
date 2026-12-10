import DkLaw.Basic

namespace DkLaw.D.B20170025705
open DkLaw

def law : Law :=
  ⟨"B20170025705", "/eli/lta/2017/257", "BEKH",
   "Bekendtgørelse for Grønland om lønpolitik og oplysningsforpligtelser om aflønning i finansielle virksomheder, finansielle holdingvirksomheder samt forsikringsholdingvirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 7, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "4", 0⟩, ⟨"§ 2, stk. 4", "11", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 3", "8", 0⟩, ⟨"§ 3", "15", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 8, stk. 2", "77 a", 1⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 12", "2", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 17, stk. 1", "2", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 5", "17", 1⟩, ⟨"§ 17, stk. 7", "17", 4⟩, ⟨"§ 17, stk. 7", "17", 1⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 1", "6", 1⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "8", 1⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "10", 3⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 1", "13", 3⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "2", 2⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "6", 1⟩, ⟨"§ 21, stk. 1", "8", 2⟩, ⟨"§ 21, stk. 1", "9", 1⟩, ⟨"§ 21, stk. 1", "9", 3⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "17", 1⟩, ⟨"§ 21, stk. 1", "18", 1⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 2", "4", 0⟩, ⟨"§ 22, stk. 3", "13", 0⟩, ⟨"§ 22, stk. 3", "15", 0⟩, ⟨"§ 22, stk. 4", "17", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 2", "§ 77 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170025705
