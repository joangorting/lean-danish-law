import DkLaw.Basic

namespace DkLaw.D.B20250067605
open DkLaw

def law : Law :=
  ⟨"B20250067605", "/eli/lta/2025/676", "BEKH",
   "Bekendtgørelse om lønpolitik og aflønning i forsikringsselskaber, forsikringsholdingvirksomheder og firmapensionskasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 9, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 3", "11", 0⟩, ⟨"§ 1, stk. 4", "12", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "8", 2⟩, ⟨"§ 2, stk. 2", "10", 2⟩, ⟨"§ 2, stk. 2", "12", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "10", 2⟩, ⟨"§ 6, stk. 2", "10", 2⟩, ⟨"§ 6, stk. 3", "10", 2⟩, ⟨"§ 7", "10", 1⟩, ⟨"§ 8, stk. 1", "10", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 17", "146", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 18, stk. 6", "18", 5⟩, ⟨"§ 18, stk. 7", "18", 1⟩, ⟨"§ 18, stk. 9", "18", 4⟩, ⟨"§ 18, stk. 9", "18", 1⟩, ⟨"§ 18, stk. 9", "18", 5⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "6", 3⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "14", 3⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21, stk. 1", "3", 1⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "14", 3⟩, ⟨"§ 21, stk. 1", "14", 4⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 1", "20", 1⟩, ⟨"§ 22, stk. 2", "18", 6⟩, ⟨"§ 22, stk. 2", "18", 7⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17", "§ 146", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250067605
