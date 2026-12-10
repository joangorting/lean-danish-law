import DkLaw.Basic

namespace DkLaw.D.B20140123105
open DkLaw

def law : Law :=
  ⟨"B20140123105", "/eli/lta/2014/1231", "BEKH",
   "Bekendtgørelse om Forsvarets masteruddannelse i militære studier", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 21, stk. 2", "20", 0⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 29, stk. 4", "29", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140123105
