import DkLaw.Basic

namespace DkLaw.D.B20140157505
open DkLaw

def law : Law :=
  ⟨"B20140157505", "/eli/lta/2014/1575", "BEKH",
   "Bekendtgørelse om kvalitetsstandarder for hjemmehjælp, rehabiliteringsforløb og træning efter servicelovens §§ 83, 83 a og 86", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩, ⟨"§ 2", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140157505
