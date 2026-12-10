import DkLaw.Basic

namespace DkLaw.D.A20150083929
open DkLaw

def law : Law :=
  ⟨"A20150083929", "/eli/lta/2015/839", "LBKH",
   "Bekendtgørelse af lov om mortifikation af værdipapirer", "Mortifikationsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "13", 0⟩, ⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 5", "2", 2⟩, ⟨"§ 7, stk. 3", "6", 4⟩, ⟨"§ 9, stk. 2", "6", 4⟩, ⟨"§ 9, stk. 3", "2", 2⟩, ⟨"§ 14", "1", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "13", 2⟩, ⟨"§ 16, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150083929
