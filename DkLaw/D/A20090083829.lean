import DkLaw.Basic

namespace DkLaw.D.A20090083829
open DkLaw

def law : Law :=
  ⟨"A20090083829", "/eli/lta/2009/838", "LBKH",
   "Bekendtgørelse af lov om tillæg til strandingsloven af 10. april 1895", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20090083829
