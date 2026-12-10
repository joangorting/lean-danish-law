import DkLaw.Basic

namespace DkLaw.D.B20260010505
open DkLaw

def law : Law :=
  ⟨"B20260010505", "/eli/lta/2026/105", "BEKH",
   "Bekendtgørelse om spildevandsforsyningsselskabers omkostninger til klimatilpasning i forhold til tag- og overfladevand, projekter vedrørende terrænnært grundvand og projekter uden for selskabernes egn", "Omkostningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 7, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "5", 4⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "9", 2⟩, ⟨"§ 8, stk. 1", "9", 3⟩, ⟨"§ 8, stk. 1", "9", 4⟩, ⟨"§ 8, stk. 1", "9", 5⟩, ⟨"§ 8, stk. 1", "9", 6⟩, ⟨"§ 8, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 9, stk. 1", "9", 4⟩, ⟨"§ 9, stk. 1", "9", 5⟩, ⟨"§ 9, stk. 3", "6", 2⟩, ⟨"§ 9, stk. 4", "6", 2⟩, ⟨"§ 9, stk. 5", "6", 2⟩, ⟨"§ 9, stk. 6", "8", 1⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 15, stk. 7", "15", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260010505
