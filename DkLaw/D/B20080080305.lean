import DkLaw.Basic

namespace DkLaw.D.B20080080305
open DkLaw

def law : Law :=
  ⟨"B20080080305", "/eli/lta/2008/803", "BEKH",
   "Bekendtgørelse for Grønland om revisionsvirksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 2", "9", 6⟩, ⟨"§ 8, stk. 2", "10", 5⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 13, stk. 1", "16", 0⟩, ⟨"§ 13, stk. 1", "17", 0⟩, ⟨"§ 15, stk. 2", "18", 2⟩, ⟨"§ 16, stk. 2", "9", 0⟩, ⟨"§ 17, stk. 2", "10", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 2", "10", 0⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "8", 1⟩, ⟨"§ 22, stk. 1", "8", 3⟩, ⟨"§ 22, stk. 1", "9", 1⟩, ⟨"§ 22, stk. 1", "9", 5⟩, ⟨"§ 22, stk. 1", "9", 6⟩, ⟨"§ 22, stk. 1", "10", 1⟩, ⟨"§ 22, stk. 1", "10", 4⟩, ⟨"§ 22, stk. 1", "10", 5⟩, ⟨"§ 22, stk. 1", "11", 1⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080080305
