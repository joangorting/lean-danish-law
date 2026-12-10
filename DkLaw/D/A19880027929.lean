import DkLaw.Basic

namespace DkLaw.D.A19880027929
open DkLaw

def law : Law :=
  ⟨"A19880027929", "/eli/lta/1988/279", "LBKH",
   "Bekendtgørelse af lov om valutaforhold m.v. (Valutaloven)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 8, [7, 8]⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 14, stk. 1", "6", 2⟩, ⟨"§ 15, stk. 2", "5", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "14", 0⟩, ⟨"§ 15, stk. 5", "3", 0⟩, ⟨"§ 15, stk. 5", "4", 0⟩, ⟨"§ 15, stk. 5", "6", 0⟩, ⟨"§ 15, stk. 5", "7", 0⟩, ⟨"§ 15, stk. 5", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19880027929
