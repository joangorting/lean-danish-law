import DkLaw.Basic

namespace DkLaw.D.B20100124105
open DkLaw

def law : Law :=
  ⟨"B20100124105", "/eli/lta/2010/1241", "BEKH",
   "Bekendtgørelse om informationspligt ved erhvervsmæssig handel med pantebreve i fast ejendom og om visse pantebrevshandleres behandling af betroede midler og garantistillelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "11", 3⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100124105
