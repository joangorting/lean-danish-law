import DkLaw.Basic

namespace DkLaw.D.A20020071229
open DkLaw

def law : Law :=
  ⟨"A20020071229", "/eli/lta/2002/712", "LBKH",
   "Bekendtgørelse af lov om visse arbejdsforhold i landbruget m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "11", 0⟩, ⟨"§ 9, stk. 4", "9", 5⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 10, stk. 2", "9", 5⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "9", 5⟩, ⟨"§ 13, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 3", "9", 5⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "9", 5⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "14", 2⟩, ⟨"§ 22", "4", 0⟩, ⟨"§ 22", "6", 0⟩, ⟨"§ 22", "8", 0⟩, ⟨"§ 22", "9", 0⟩, ⟨"§ 22", "10", 2⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020071229
