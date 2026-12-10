import DkLaw.Basic

namespace DkLaw.D.A19860063529
open DkLaw

def law : Law :=
  ⟨"A19860063529", "/eli/lta/1986/635", "LBKH",
   "Bekendtgørelse af lov om anerkendelse og fuldbyrdelse af nordiske afgørelser om privatretlige krav og om ændring af retsplejeloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 1, stk. 1", "8", 0⟩, ⟨"§ 1, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 9, stk. 4", "5", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860063529
