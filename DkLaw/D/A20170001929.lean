import DkLaw.Basic

namespace DkLaw.D.A20170001929
open DkLaw

def law : Law :=
  ⟨"A20170001929", "/eli/lta/2017/19", "LBKH",
   "Bekendtgørelse af lov om Hav- og Fiskerifonden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "11 a" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "13 a" ⟨"active", 2, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10", "1", 1⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170001929
