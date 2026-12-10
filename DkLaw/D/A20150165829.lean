import DkLaw.Basic

namespace DkLaw.D.A20150165829
open DkLaw

def law : Law :=
  ⟨"A20150165829", "/eli/lta/2015/1658", "LBKH",
   "Bekendtgørelse af lov om høstpant (Høstpantebrevsloven)", "Høstpantebrevsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 4", "2", 2⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 9", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150165829
