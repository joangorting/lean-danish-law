import DkLaw.Basic

namespace DkLaw.D.B20000050705
open DkLaw

def law : Law :=
  ⟨"B20000050705", "/eli/lta/2000/507", "BEKH",
   "Bekendtgørelse om fastsættelse af skattemyndighed efter afskrivningsloven og ejendomsavancebeskatningsloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000050705
