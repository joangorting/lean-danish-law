import DkLaw.Basic

namespace DkLaw.D.B20190025005
open DkLaw

def law : Law :=
  ⟨"B20190025005", "/eli/lta/2019/250", "BEKH",
   "Bekendtgørelse om obligatorisk brug af ansøgningsskemaer eller digital selvbetjening ved indgivelse af ansøgning til Udlændingestyrelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "5", 3⟩, ⟨"§ 3, stk. 2", "6", 2⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 3", "2", 1⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190025005
