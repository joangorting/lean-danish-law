import DkLaw.Basic

namespace DkLaw.D.A20130079729
open DkLaw

def law : Law :=
  ⟨"A20130079729", "/eli/lta/2013/797", "LBKH",
   "Bekendtgørelse af lov om valgmenigheder (Valgmenighedsloven)", "Valgmenighedsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "14", 1⟩, ⟨"§ 3, stk. 1", "11", 2⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 3", "11", 3⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 3", "3", 3⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 3", "2", 2⟩, ⟨"§ 17, stk. 1", "14", 2⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 4", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130079729
