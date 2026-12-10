import DkLaw.Basic

namespace DkLaw.D.A20170003529
open DkLaw

def law : Law :=
  ⟨"A20170003529", "/eli/lta/2017/35", "LBKH",
   "Bekendtgørelse af lov om strukturforanstaltninger vedrørende fiskerisektoren", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "10 a" ⟨"active", 2, []⟩ .leaf)) "10 b" ⟨"active", 1, []⟩ (.node (.node .leaf "11" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf) "17 a" ⟨"repealed", 0, []⟩ .leaf))) "18" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "6 a" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 10 b", "6", 0⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 1", "14", 4⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 18, stk. 6", "18", 5⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170003529
