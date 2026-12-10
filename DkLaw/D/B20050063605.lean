import DkLaw.Basic

namespace DkLaw.D.B20050063605
open DkLaw

def law : Law :=
  ⟨"B20050063605", "/eli/lta/2005/636", "BEKH",
   "Bekendtgørelse om pligtaflevering af offentliggjort materiale", "Pligtafleveringsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 8", "1", 1⟩, ⟨"§ 1, stk. 8", "1", 2⟩, ⟨"§ 1, stk. 8", "1", 3⟩, ⟨"§ 1, stk. 8", "1", 4⟩, ⟨"§ 1, stk. 8", "1", 5⟩, ⟨"§ 1, stk. 8", "1", 6⟩, ⟨"§ 1, stk. 8", "1", 7⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 22, stk. 1", "3", 1⟩, ⟨"§ 22, stk. 1", "3", 2⟩, ⟨"§ 22, stk. 1", "4", 3⟩, ⟨"§ 22, stk. 1", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050063605
